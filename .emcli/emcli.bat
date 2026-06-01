@echo off

Rem allow "!var!" delayed variable expansion syntax
setlocal EnableDelayedExpansion

Rem ---------------------------------------------------------------------------
Rem Run an emcli command.
Rem ---------------------------------------------------------------------------

Rem Note: this code should be kept in sync with the shell script "emcli".

Rem ***************************************************************************
Rem FUTURE: Keep these values in sync with the java version that built emcli.
Rem
Rem Initialize the minimum java version required to run this version of emcli.
Rem This java program minimum version must have 2 parts.

Rem major release number
set X_JAVA_MIN_VERSION_PART1=1
Rem minor release number
set X_JAVA_MIN_VERSION_PART2=7
Rem ***************************************************************************

Rem If there was a help option for this wrapper script, this would be the text:
Rem ---------------------------------------------------------------------------
Rem Description
Rem -----------
Rem
Rem This script runs an emcli verb,
Rem passing any user-set options (environment variable EMCLI_OPTS) to java.
Rem
Rem Java version 1.7 or greater is required.
Rem
Rem From the Windows command line, each arg that contains an "="
Rem must be surrounded with a leading and trailing double quote,
Rem since cmd.exe command line parsing stops at the first unquoted "=".
Rem
Rem The search directory order to find an acceptable version of java is:
Rem   1) EMCLI_JAVA_BINDIR environment variable if it is set
Rem   2) JAVA_HOME/bin
Rem   3) ORACLE_HOME/jdk/bin
Rem   4) list of dirs in environment variable PATH
Rem
Rem User settable environment variables:
Rem   EMCLI_JAVA_BINDIR (read/write)
Rem     -- user can set this to try the java program in this directory first
Rem     -- This environment variable is always set by this script
Rem        to the directory of the java program executed to run emcli.
Rem        It may be used internally by the client-side of some emcli verbs
Rem        to guarantee that sub-programs use a compatible version of java.
Rem   EMCLI_OPTS
Rem     -- user can set this space-separated list of additional java options
Rem
Rem Other environment variables used:
Rem   EMCLI_STATE_DIR
Rem     -- the emcli setup directory
Rem     -- set and used internally by the emcli framework
Rem   JAVA_HOME
Rem     -- standard environment variable
Rem   ORACLE_HOME
Rem     -- standard environment variable
Rem   PATH
Rem     -- standard environment variable
Rem ---------------------------------------------------------------------------

Rem ---------------------------------------------------------------------------
Rem Implementation notes:
Rem
Rem Expert Tip: safe-syntax string compare requires doubling all quotes
Rem             (this also allows safe looping over chars in a string)
Rem     if "%strA:"=""%" == "%strB:"=""%"
Rem
Rem Expert Tip: delayed variable expansion ("!" surrounding outer variable)
Rem             allows variables in substrings
Rem     set xsubstr=!xstr:~%xstart%,%xlen%!
Rem
Rem Expert Tip: force cmd switch /v:on for delayed variable expansion feature
Rem     setlocal EnableDelayedExpansion
Rem ---------------------------------------------------------------------------

Rem run the main program and exit
goto mainProgram

Rem ---------------------------------------------------------------------------
Rem                FUNCTION printErr
Rem ---------------------------------------------------------------------------
Rem Print message to stderr.
Rem Do not prefix input message with anything.
Rem
Rem param arglist: all args are printed as a space-separated list to stderr
Rem
:printErr
Rem -----

Rem print to stderr with no added spaces at the start or end of the message
echo 1>&2%*

Rem RETURN from function
goto :EOF
Rem end FUNCTION printErr
Rem ---------------------------------------------------------------------------

Rem ---------------------------------------------------------------------------
Rem                FUNCTION checkAndSetJava
Rem ---------------------------------------------------------------------------
Rem Set global variable X_EMCLI_JAVA_PROGRAM (unless it is already set)
Rem and global variable X_JAVA_BINDIR if the input java bindir to try
Rem has a java program compatible with the minimum acceptable java version.
Rem Only the first two parts of the versions are used
Rem to determine compatibility.
Rem
Rem globals read:
Rem   X_JAVA_FILENAME
Rem   X_JAVA_MIN_VERSION_PART1
Rem   X_JAVA_MIN_VERSION_PART2
Rem globals write:
Rem   X_EMCLI_JAVA_PROGRAM
Rem   X_JAVA_BINDIR
Rem
Rem param try_java_bindir: potential java bindir which contains a java program
Rem return: none
Rem


:checkAndSetJava
Rem ------------

set x_bindir=%1
if not defined x_bindir goto endCheckAndSetJava

Rem --------------------------------------------------------
Rem chop first and last char if they are both quotes
Rem (safe function calling requires quoting all parameters)

set x_first_char=%x_bindir:~0,1%
Rem assert: x_first_char is defined
if not "%x_first_char:"=""%" == """" goto endChopQuotes
set x_temp_bindir=%x_bindir:~1%

if not defined x_temp_bindir goto endChopQuotes
set x_last_char=%x_temp_bindir:~-1,1%
Rem assert: x_last_char is defined
if not "%x_last_char:"=""%" == """" goto endChopQuotes
set x_bindir=%x_temp_bindir:~0,-1%

:endChopQuotes
Rem ----------

Rem --------------------------------------------------------
Rem check required globals and input parameter

if not defined x_bindir goto endCheckAndSetJava
set x_try_java=%x_bindir%\%X_JAVA_FILENAME%
if not exist "%x_try_java%" goto endCheckAndSetJava

if defined X_JAVA_MIN_VERSION_PART1 goto javaMinVersion1Set
call :printErr Internal Error: global variable X_JAVA_MIN_VERSION_PART1 in the emcli script is not set
goto endCheckAndSetJava
:javaMinVersion1Set
Rem ---------------

if defined X_JAVA_MIN_VERSION_PART2 goto javaMinVersion2Set
call :printErr Internal Error: global variable X_JAVA_MIN_VERSION_PART2 in the emcli script is not set
goto endCheckAndSetJava
:javaMinVersion2Set
Rem ---------------

Rem --------------------------------------------------------
Rem get line 1 of "java -version" output

Rem initialize each version part to be not defined
set x_ver_part1=
set x_ver_part2=

Rem implementation notes:
Rem -- must call cmd.exe with a quoted command string
Rem    to be able to redirect stderr, which has the output version string
Rem -- to handle embedded spaces, %x_try_java% must also be quoted
Rem    -- note that cmd.exe strips off outer matching quotes
Rem       without interpreting contents, and then strips off quotes
Rem       surrounding the command name and each arg
Rem
for /F "usebackq tokens=*" %%G in (
  `cmd.exe /c ""%x_try_java%" -version 2>&1"`
  ) do (
  set x_line1=%%G
  goto endGetLine1
)
:endGetLine1
Rem --------
if not defined x_line1 goto endCheckAndSetJava

Rem --------------------------------------------------------
Rem strip chars from start: non-digits up to first digit

:stripLeadingNonDigits
Rem ------------------

if not defined x_line1 goto endStripLeadingNonDigits
set x_char=%x_line1:~0,1%
Rem assert: x_char is defined
if "%x_char:"=""%" lss "0" goto stripNextLeadingChar
if "%x_char:"=""%" gtr "9" goto stripNextLeadingChar
Rem assert: x_char is a numeric digit
goto endStripLeadingNonDigits

:stripNextLeadingChar
Rem -----------------
set x_line1=%x_line1:~1%
goto stripLeadingNonDigits

:endStripLeadingNonDigits
Rem ---------------------

Rem --------------------------------------------------------
Rem get part 1 of version

:getVersionPart1
Rem ------------

if not defined x_line1 goto endGetVersionPart1
set x_char=%x_line1:~0,1%
Rem assert: x_char is defined
if "%x_char:"=""%" lss "0" goto endGetVersionPart1
if "%x_char:"=""%" gtr "9" goto endGetVersionPart1
Rem assert: x_char is a numeric digit
set x_ver_part1=%x_ver_part1%%x_char%
set x_line1=%x_line1:~1%
goto getVersionPart1

:endGetVersionPart1
Rem ---------------------

Rem --------------------------------------------------------
Rem skip over dot

:checkDot
Rem -----

if not defined x_line1 goto endCheckDot
set x_char=%x_line1:~0,1%
Rem assert: x_char is defined
if "%x_char:"=""%" neq "." goto endCheckDot
Rem assert: x_char is a dot
set x_line1=%x_line1:~1%

:endCheckDot
Rem --------

Rem --------------------------------------------------------
Rem get part 2 of version

:getVersionPart2
Rem ------------

if not defined x_line1 goto endGetVersionPart2
set x_char=%x_line1:~0,1%
Rem assert: x_char is defined
if "%x_char:"=""%" lss "0" goto endGetVersionPart2
if "%x_char:"=""%" gtr "9" goto endGetVersionPart2
Rem assert: x_char is a numeric digit
set x_ver_part2=%x_ver_part2%%x_char%
set x_line1=%x_line1:~1%
goto getVersionPart2

:endGetVersionPart2
Rem ---------------------

Rem --------------------------------------------------------
Rem if this java program version is greater than or equal to the minimum,
Rem set X_EMCLI_JAVA_PROGRAM to this java program path

if not defined x_ver_part1 goto endCompareVersions
if not defined x_ver_part2 goto endCompareVersions

if "%x_ver_part1:"=""%" lss "%X_JAVA_MIN_VERSION_PART1:"=""%" goto endCompareVersions
if "%x_ver_part1:"=""%" gtr "%X_JAVA_MIN_VERSION_PART1:"=""%" goto setJavaProgram

if "%x_ver_part2:"=""%" lss "%X_JAVA_MIN_VERSION_PART2:"=""%" goto endCompareVersions
goto setJavaProgram

:setJavaProgram
Rem -----------
Rem this java program version is ok

set X_EMCLI_JAVA_PROGRAM=%x_try_java%
set X_JAVA_BINDIR=%x_bindir%
goto endCompareVersions

:endCompareVersions
Rem ---------------
goto endCheckAndSetJava

Rem --------------------------------------------------------
:endCheckAndSetJava
Rem ---------------

Rem cleanup namespace
set x_bindir=
set x_char=
set x_first_char=
set x_last_char=
set x_line1=
set x_temp_bindir=
set x_try_java=
set x_ver_part1=
set x_ver_part2=

Rem RETURN from function
goto :EOF
Rem end FUNCTION checkAndSetJava
Rem ---------------------------------------------------------------------------

Rem ---------------------------------------------------------------------------
Rem ---------------------------------------------------------------------------
Rem                MAIN PROGRAM
Rem ---------------------------------------------------------------------------
Rem
Rem environment variables used:
Rem   EMCLI_JAVA_BINDIR  (read/write, user-settable)
Rem   EMCLI_OPTS         (read, user-settable)
Rem   EMCLI_STATE_DIR    (read, internal-only)
Rem   JAVA_HOME          (read)
Rem   ORACLE_HOME        (read)
Rem   PATH               (read)
Rem
Rem global variables used by functions:
Rem   X_JAVA_FILENAME           (read)
Rem   X_JAVA_MIN_VERSION_PART1  (read)
Rem   X_JAVA_MIN_VERSION_PART2  (read)
Rem   X_EMCLI_JAVA_PROGRAM      (read/write)
Rem   X_JAVA_BINDIR             (read/write)
Rem
:mainProgram
Rem --------

Rem directory containing this emcli script
set X_EMCLI_DIR=%~dp0
Rem remove trailing backslash char to prevent later quoting trouble
set X_EMCLI_DIR=%X_EMCLI_DIR:~0,-1%


   set file="%X_EMCLI_DIR%\..\install\scripts\installenv.bat"
   IF EXIST  %file% ( 
       set OracleHome="%X_EMCLI_DIR%\.."
   )        
   


:endPart
  
:endPart1

set X_EMCLI_RETVAL=0

Rem used in messages
set x_java_min_version=%X_JAVA_MIN_VERSION_PART1%.%X_JAVA_MIN_VERSION_PART2%

Rem determine java executable filename for this OS
set X_JAVA_FILENAME=java.exe

Rem --------------------------------------------------------
Rem set X_EMCLI_JAVA_PROGRAM
Rem   to the java program that this script invokes to run the emcli verb
Rem
Rem Search a list of locations for the first directory
Rem with a java program of version java_min_version or greater.
Rem
Rem The search directory order to find an acceptable version of java is:
Rem   1) EMCLI_JAVA_BINDIR environment variable if it is set
Rem   2) JAVA_HOME/bin
Rem   3) ORACLE_HOME/jdk/bin
Rem   4) list of dirs in environment variable PATH

Rem initialize to not defined
set X_EMCLI_JAVA_PROGRAM=

if defined X_EMCLI_JAVA_PROGRAM goto gotJavaProgram
Rem X_EMCLI_JAVA_PROGRAM is not set
if not defined EMCLI_JAVA_BINDIR goto skipEmcliJavaBindir
Rem EMCLI_JAVA_BINDIR is set
call :checkAndSetJava "%EMCLI_JAVA_BINDIR%"
:skipEmcliJavaBindir
Rem ----------------

if defined X_EMCLI_JAVA_PROGRAM goto gotJavaProgram
Rem X_EMCLI_JAVA_PROGRAM is not set
if not defined JAVA_HOME goto skipJavaHome
Rem JAVA_HOME is set
call :checkAndSetJava "%JAVA_HOME%\bin"
:skipJavaHome
Rem ---------

if defined X_EMCLI_JAVA_PROGRAM goto gotJavaProgram
Rem X_EMCLI_JAVA_PROGRAM is not set
if not defined OracleHome goto skipOracleHome
Rem ORACLE_HOME is set
IF EXIST  "%OracleHome%\install\scripts\installenv.bat" ( 
call "%OracleHome%\install\scripts\installenv.bat"
)
IF EXIST  "%OracleHome%\install\scripts\installenv.bat" ( 
call :checkAndSetJava "%JAVA_HOME%\bin"
)
:skipOracleHome

Rem -----------

Rem --------------------------------------------------------
Rem split PATH on ";' and try each directory in order

if defined X_EMCLI_JAVA_PROGRAM goto gotJavaProgram
Rem X_EMCLI_JAVA_PROGRAM is not set
if not defined PATH goto skipPath
Rem PATH is set

set x_path=%PATH%
:pathLoop
Rem -----
if not defined x_path goto endPathLoop
set /A x_path_pos=-1
Rem string position is zero based

:searchSemicolon
Rem ------------
set /A x_path_pos+=1
set x_path_char=!x_path:~%x_path_pos%,1!
if not defined x_path_char goto notFoundSemicolon
if "%x_path_char:"=""%" == ";" goto foundSemicolon
goto searchSemicolon

:notFoundSemicolon
Rem --------------
set x_this_pathdir=%x_path%
set x_path=
goto processPathDir

:foundSemicolon
Rem -----------
set /A x_path_pos_after=x_path_pos+1
set x_this_pathdir=!x_path:~0,%x_path_pos%!
set x_path=!x_path:~%x_path_pos_after%!
goto processPathDir

:processPathDir
Rem -----------
if not defined x_this_pathdir goto skipThisPathdir
Rem x_this_pathdir is set

call :checkAndSetJava "%x_this_pathdir%"
if defined X_EMCLI_JAVA_PROGRAM goto endPathLoop

:skipThisPathdir
Rem ------------

goto pathLoop
:endPathLoop
Rem --------

:skipPath
Rem -----
Rem --------------------------------------------------------
Rem if cannot find acceptable java program, print error message and exit

if defined X_EMCLI_JAVA_PROGRAM goto gotJavaProgram
Rem cannot find an acceptable java version to run the emcli verbs
call :printErr Unable to find a java program of version "%x_java_min_version%" or greater for execution.
call :printErr Set the JAVA_HOME environment variable to a java "%x_java_min_version%" or greater home.
goto errExit

Rem --------------------------------------------------------
Rem set environment variable EMCLI_JAVA_BINDIR
Rem   to the directory containing X_EMCLI_JAVA_PROGRAM
Rem   -- EMCLI_JAVA_BINDIR is used by the client-side of some emcli verbs
Rem      to guarantee that sub-programs use a compatible version of java

:gotJavaProgram
Rem -----------

Rem X_EMCLI_JAVA_PROGRAM and X_JAVA_BINDIR were set by checkAndSetJava

Rem override any previous value
set EMCLI_JAVA_BINDIR=%X_JAVA_BINDIR%

Rem --------------------------------------------------------
Rem run the emcli verb

Rem %0 is this file, %* is the list of args passed to this command.
Rem %~dp0 expands %0 to a drive letter and path including final backslash,
Rem not including the file name and extension.
Rem




Rem main emcli jar

set X_EMCLI_JAR=%X_EMCLI_DIR%\emCLI.jar
REM set EMCORE_EMCLI_JAR=%OracleHome%\sysman\jlib\emCLI.jar

REM if not defined OracleHome goto endPart2
REM  if NOT EXIST %EMCORE_EMCLI_JAR% goto endPart2
REM     set X_EMCLI_JAR=%EMCORE_EMCLI_JAR%
  

:endPart2

Rem jar needed when specifying an EM SSO Username for "emcli setup ..."
set x_emcli_sso_jar=%X_EMCLI_DIR%\http_client.jar
Rem emcli classpath
set X_EMCLI_CLASSPATH=%x_emcli_sso_jar%

Rem cleanup namespace
set X_JAVA_BINDIR=
set X_JAVA_FILENAME=
set X_JAVA_MIN_VERSION_PART1=
set X_JAVA_MIN_VERSION_PART2=
set x_emcli_sso_jar=
set x_java_min_version=
set x_path=
set x_path_char=
set x_path_pos=
set x_path_pos_after=
set x_this_pathdir=

Rem these are unavoidably environment vars when emcli is called,
Rem and all such var names are prefixed with "X_EMCLI_"
Rem
Rem set X_EMCLI_CLASSPATH=
Rem set X_EMCLI_DIR=
Rem set X_EMCLI_JAR=
Rem set X_EMCLI_JAVA_PROGRAM=
Rem set X_EMCLI_RETVAL=

Rem implementation notes:
Rem -- user environment variable EMCLI_OPTS may represent several options
Rem    or it may not be defined at all, so it must not be quoted in this usage;
Rem    normally variables are quoted when their value may contain a space

Rem overriding the System property "user.name" is necessary on Windows

Rem run the emcli verb, passing any user-set options EMCLI_OPTS to java
Rem
Rem specify a large maximum heap size (-Xmx option) 
Rem for mp verbs which put things into memory temporarily
Rem
setlocal DisableDelayedExpansion
"%X_EMCLI_JAVA_PROGRAM%" -Dhttps.protocols="TLSv1,TLSv1.1,TLSv1.2" -Duser.name="%USERDOMAIN%\%USERNAME%" -DoracleHome="%OracleHome%" -Demcli.dir="%X_EMCLI_DIR%" -Djava.class.path="%X_EMCLI_CLASSPATH%" -Demcli.state.dir="%EMCLI_STATE_DIR%" -Xmx512m %EMCLI_OPTS% -jar "%X_EMCLI_JAR%" %*

Rem exit with the return code from the last command
set X_EMCLI_RETVAL=%errorlevel%
setlocal EnableDelayedExpansion

:endMainProgram
Rem -----------
Rem EXIT program
goto endAll

Rem end MAIN PROGRAM
Rem ---------------------------------------------------------------------------
Rem ---------------------------------------------------------------------------

Rem ---------------------------------------------------------------------------
Rem exit points

:errExit
Rem ----
set X_EMCLI_RETVAL=1
goto endAll

:endAll
Rem ---

Rem FUTURE: retire clean up
Rem clean up any unpacked shared libraries still lingering
Rem this can't be done by the JVM (with deleteOnExit for example)
Rem because the JVM holds the file open until it dies
Rem
Rem DEL /F /Q "%TMP%\emsv*.*" 1>nul 2>nul

Rem FUTURE: rethink basic design
Rem /B switch to exit command does not return the correct value to mks sh.
Rem However, no /B switch causes an exit from cmd.exe.
Rem
Rem Note also that EMCLI_TEST_ROOT is not a generic-enough variable name
Rem for its purpose here -- this part of the code should be redesigned.
Rem
Rem use the env var EMCLI_TEST_ROOT to determine if we are in a test script

if not defined EMCLI_TEST_ROOT goto interactiveExit
Rem not interactive use

Rem exit cmd.exe with the same return code as the emcli verb
exit %X_EMCLI_RETVAL%

:interactiveExit
Rem -------------
Rem interactive use

Rem return from emcli without the correct return code
exit /B %X_EMCLI_RETVAL%
