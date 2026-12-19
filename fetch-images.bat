@echo off
rem Laster ned alle bilder fra Vev sitt CDN til images\ (dobbeltklikk på filen).
rem Krever curl, som følger med Windows 10 og 11. Kjør mens Vev-abonnementet er aktivt.
cd /d "%~dp0"
if not exist images mkdir images
if not exist images\partners mkdir images\partners

set A=https://cdn.vev.design/cdn-cgi/image
set ACC1=private/9C2bFIvKPRUDVBgO7jSSj83MzRn1/image
set ACC2=private/gvtjdIBjmTRbwpT5WCpdvizG9RN2/image
set H=q=82,w=1920
set P=q=85,w=800
set FAIL=0

call :get "%A%/f=png,w=320/%ACC1%/kQmJ_9ylO9.png" images\logo.png
call :get "%A%/f=jpeg,q=82,w=1200,h=628,fit=crop/%ACC1%/XOJrYcOxO4.jpg" images\og.jpg
call :get "%A%/%H%/%ACC1%/XOJrYcOxO4.jpg" images\hero-forest.jpg
call :get "%A%/%H%/%ACC1%/Lqm2ELQzqv.jpg" images\hero-about.jpg

call :get "%A%/%H%/%ACC1%/OEdkPaxYMXU" images\case-1.jpg
call :get "%A%/%H%/%ACC1%/axAqqcTYoE.jpg" images\case-2.jpg
call :get "%A%/%H%/%ACC1%/2wPX03Y9lj.jpg" images\case-3.jpg
call :get "%A%/%H%/%ACC1%/OEdkPaxYMXU" images\case-4.jpg
call :get "%A%/%H%/%ACC1%/mVcTLcRAknM" images\case-5.jpg
call :get "%A%/%H%/%ACC1%/Lqm2ELQzqv.jpg" images\case-6.jpg

call :get "%A%/%P%/%ACC1%/WLVtw3Lr6Y.png" images\partners\ragnvald-t-blindheim.png
call :get "%A%/%P%/%ACC1%/7zyhKJqS61.png" images\partners\kristian-lunde.png
call :get "%A%/%P%/%ACC1%/WPQB68xsIO.png" images\partners\havard-larsen.png
call :get "%A%/%P%/%ACC1%/-n5xT-iATl.png" images\partners\ronny-dragnes.png
call :get "%A%/%P%/%ACC1%/lTdqUEO5y_.png" images\partners\geir-jovik.png
call :get "%A%/%P%/%ACC1%/KPCO2FZQ0c.png" images\partners\lars-erik-lorentzen.png
call :get "%A%/%P%/%ACC2%/67kEMFGmiL_2krrdt.jpg" images\partners\audun-marken.jpg
call :get "%A%/%P%/%ACC2%/4i_KQNVYXv_2krrel.jpg" images\partners\hakon-hjorthoy.jpg

echo.
if "%FAIL%"=="0" (echo Ferdig. Alle bilder er lastet ned.) else (echo Noen bilder feilet - kjor filen paa nytt.)
pause
exit /b

:get
curl -fsSL --retry 3 --max-time 60 -o "%~2" "%~1"
if errorlevel 1 (echo FEIL %~2 & set FAIL=1) else (echo ok   %~2)
exit /b
