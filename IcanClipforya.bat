@echo off
TITLE YouTube Clipper by yt-dlp

echo -----------------------------------------
echo        YOUTUBE VIDEO CLIPPER (MP4)
echo -----------------------------------------
echo.

set /p url=Paste YouTube URL: 
set /p start=Clip Start Time (HH:MM:SS): 
set /p end=Clip End Time (HH:MM:SS): 

echo.
echo Clipping %url% from %start% to %end% ...
echo.

yt-dlp "%url%" ^
 --download-sections "*%start%-%end%" ^
 -f "bv*[vcodec^=avc1]+ba[ext=m4a]/b[ext=mp4]" ^
 --merge-output-format mp4 ^
 -o "%(title)s_%start%-%end%.mp4"

echo.
echo ------------------------------
echo       CLIP COMPLETE!
echo ------------------------------
echo Output: (Video Title)_%start%-%end%.mp4
echo.
pause
