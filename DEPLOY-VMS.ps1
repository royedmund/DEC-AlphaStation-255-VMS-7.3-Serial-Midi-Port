#requires -Version 5.1
<#
.SYNOPSIS
    Deploy native AlphaStation MIDI sources via FTP (Windows 11).
.DESCRIPTION
    Does not compile, configure serial ports, delete files, or flash firmware.
    Existing VMS directories must be created before deployment.
    FTP credentials are prompted for and passed via curl stdin, never saved.
    FTP is plaintext: use only on a trusted, isolated network.
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory=$true)]
    [ValidatePattern('^[A-Za-z0-9][A-Za-z0-9.-]*$')]
    [string]$FtpHost,
    [ValidateRange(1,65535)][int]$Port = 21,
    [ValidatePattern('^(?:[A-Za-z0-9_$-]+:)?\[\s*\.?[A-Za-z0-9_$-]+(?:\.[A-Za-z0-9_$-]+)*\]$')]
    [string]$VmsRoot = '[.MIDI]',
    [string]$UserName,
    [switch]$PlayerOnly,
    [switch]$Plan,
    [switch]$Active
)
$ErrorActionPreference = 'Stop'
$root = $VmsRoot.TrimEnd(']')
$items = @(
    @{ Local='BUILD.COM';     Dir='';             Mode='ASCII' }
    @{ Local='SETMIDI.COM';   Dir='';             Mode='ASCII' }
    @{ Local='TEST.COM';      Dir='';             Mode='ASCII' }
    @{ Local='MIDIPROT.H';    Dir='COMMON';       Mode='ASCII' }
    @{ Local='MIDIPLAY.C';    Dir='MIDIPLAY';      Mode='ASCII' }
    @{ Local='TESTPROTO.C';   Dir='MIDIPLAY';      Mode='ASCII' }
    @{ Local='DEMO/CSIRAC/ACMSDEMO.MID'; Dir='DEMO.CSIRAC'; Mode='BINARY' }
)
if (-not $PlayerOnly) {
    $items += @(
        @{ Local='MIDIVIS.C';   Dir='MIDIVIS'; Mode='ASCII' }
        @{ Local='MIDIVIS.H';   Dir='MIDIVIS'; Mode='ASCII' }
        @{ Local='MIDIVIS.OPT'; Dir='MIDIVIS'; Mode='ASCII' }
    )
}
# Validate every local input before connecting. VMS paths use native CWD syntax,
# not a Unix directory hierarchy or the process-local MIDI_ROOT logical.
$manifest = foreach ($item in $items) {
    $local = Join-Path $PSScriptRoot $item.Local
    if (-not (Test-Path -LiteralPath $local -PathType Leaf)) {
        throw "Missing deployment input: $local"
    }
    $dir = $root + $(if ($item.Dir) { '.' + $item.Dir }) + ']'
    $name = [IO.Path]::GetFileName($local).ToUpperInvariant()
    $encoded = [Uri]::EscapeDataString($dir)
    $url = 'ftp://{0}:{1}/{2}/{3}' -f $FtpHost,$Port,$encoded,$name
    [pscustomobject]@{
        Source=$item.Local; Local=$local; Directory=$dir; File=$name
        Mode=$item.Mode; Url=$url
    }
}
$manifest | Format-Table Source,Directory,File,Mode -AutoSize | Out-Host
if ($Plan) { return }

$curl = (Get-Command curl.exe -CommandType Application -ErrorAction Stop).Source
Write-Warning 'FTP transmits credentials and data in plaintext. Use a trusted local network only.'
if ($UserName) {
    $credential = Get-Credential -UserName $UserName -Message "FTP login for $FtpHost"
} else {
    $credential = Get-Credential -Message "FTP login for $FtpHost"
}
if (-not $credential) { throw 'FTP login cancelled.' }
$secret = $credential.GetNetworkCredential().Password
# PS 5.1 native stdin defaults to ASCII. Reject unsupported characters rather
# than silently corrupting credentials. Escape curl config quotes/backslashes.
if ($credential.UserName -match ':' -or
    ($credential.UserName + $secret) -match '[^\x20-\x7E]') {
    throw 'FTP login must use printable ASCII; username must not contain a colon.'
}
$auth = 'user = "' + ($credential.UserName + ':' + $secret).Replace('\','\\').Replace('"','\"') + '"'
$secret = $null
$common = @('--disable','--config','-','--globoff','--noproxy','*',
            '--silent','--show-error','--fail','--connect-timeout','15',
            '--max-time','120','--ftp-method','singlecwd','--disable-epsv')
if ($Active) { $common += @('--ftp-port','-') }
function Invoke-Transfer([string[]]$Options) {
    # Credential is sent to curl's config reader, not in argv or a disk file.
    $auth | & $curl @common @Options
    if ($LASTEXITCODE -ne 0) {
        throw "FTP transfer failed (curl exit $LASTEXITCODE). Stop and inspect the server; no automatic retry."
    }
}
$tmp = $null
try {
    # Do not NLST empty target directories: older FTP servers may report
    # "no files found" as a failure. Each upload checks CWD itself.
    # Send procedures last, after the sources and verified MIDI file.
    $ordered = @($manifest | Where-Object { $_.Directory -ne ($root + ']') })
    $ordered += @($manifest | Where-Object { $_.Directory -eq ($root + ']') })
    foreach ($entry in $ordered) {
        Write-Host "Uploading $($entry.Source) -> $($entry.Directory)$($entry.File) [$($entry.Mode)]"
        $options = @('--upload-file',$entry.Local)
        if ($entry.Mode -eq 'ASCII') { $options += '--use-ascii' }
        Invoke-Transfer ($options + $entry.Url)
        if ($entry.Mode -eq 'BINARY') {
            # FTP image mode is the default. Read back the just-uploaded file
            # and compare exact bytes; detect RMS padding/translation.
            $tmp = [IO.Path]::GetTempFileName()
            Invoke-Transfer @('--output',$tmp,$entry.Url)
            $localHash = (Get-FileHash -LiteralPath $entry.Local -Algorithm SHA256).Hash
            $remoteHash = (Get-FileHash -LiteralPath $tmp -Algorithm SHA256).Hash
            if ($localHash -ne $remoteHash) {
                throw "Binary verification failed for $($entry.File). Inspect RMS record format and exact byte count before playback."
            }
            Write-Host ("Verified {0}: {1} bytes, SHA256 {2}" -f $entry.File,(Get-Item -LiteralPath $entry.Local).Length,$localHash)
            Remove-Item -LiteralPath $tmp -Force
            $tmp = $null
        }
    }
    Write-Host 'FTP deployment complete. In Telnet: @MIDI_ROOT:[000000]BUILD PLAYER'
    Write-Host 'Then: @MIDI_ROOT:[000000]TEST'
} finally {
    if ($tmp -and (Test-Path -LiteralPath $tmp)) { Remove-Item -LiteralPath $tmp -Force }
    $auth = $null
    $credential = $null
}
