@echo on
"%PYTHON%" -c "from scripts.build_babel import compile_mo_release; compile_mo_release()"
if errorlevel 1 exit /b 1
"%PYTHON%" -m pip install . -vv --no-deps --no-build-isolation --disable-pip-version-check
if errorlevel 1 exit /b 1
if not exist "%PREFIX%\Menu" mkdir "%PREFIX%\Menu"
if errorlevel 1 exit /b 1
copy /Y "%RECIPE_DIR%\menu\gaphor.json" "%PREFIX%\Menu\gaphor.json"
if errorlevel 1 exit /b 1
copy /Y "%SRC_DIR%\_packaging\windows\gaphor.ico" "%PREFIX%\Menu\gaphor.ico"
if errorlevel 1 exit /b 1
