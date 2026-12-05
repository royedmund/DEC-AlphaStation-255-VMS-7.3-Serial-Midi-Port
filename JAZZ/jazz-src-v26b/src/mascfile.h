
/*
**  jazz - a midi sequencer for Linux
**
**  Copyright (C) 1994-1996 Andreas Voss (andreas@avix.rhein-neckar.de)
**
**  Copyright (C) 1995-1996 Per Sigmond (Per.Sigmond@hia.no)
**
**  This program is free software; you can redistribute it and/or modify
**  it under the terms of the GNU General Public License as published by
**  the Free Software Foundation; either version 2 of the License, or
**  (at your option) any later version.
**
**  This program is distributed in the hope that it will be useful,
**  but WITHOUT ANY WARRANTY; without even the implied warranty of
**  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
**  GNU General Public License for more details.
**
**  You should have received a copy of the GNU General Public License
**  along with this program; if not, write to the Free Software
**  Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.
*/


#ifndef mascfile_h
#define mascfile_h

#ifndef events_h
#include "events.h"
#endif

class tAsciiWrite : public tWriteBase
{
  public:
#ifndef VMS
    virtual void Write(tEvent *e, uchar *dat, int len);
#else
    virtual int Write(tEvent *e, uchar *dat, int len);
#endif
    virtual void NextTrack();
    virtual int  Open(char *fname, int nTracks, int TicksPerQuarter);
};


class tAsciiRead : public tReadBase
{
  public:
    virtual tEvent *Read();
    virtual int NextTrack();
    virtual int Open(char *fname);
};

#endif

