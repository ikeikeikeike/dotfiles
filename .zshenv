# history settings moved to .zshrc to avoid duplication
# Only environment variables should be set here
export HISTFILE=$HOME/.zsh_history


# for debug
# zmodload zsh/zprof && zprof


# Archi & Distribution
if [ -x /usr/bin/uname ] || [ -x /bin/uname ]; then
  case "`uname -sr`" in
    FreeBSD*);    export ARCHI="freebsd" ;;
    Linux*);      export ARCHI="linux"   ;;
    CYGWIN*);     export ARCHI="cygwin"  ;;
    IRIX*);       export ARCHI="irix"    ;;
    OSF1*);       export ARCHI="osf1"    ;;
    Darwin*);     export ARCHI="darwin"  ;;
    *);           export ARCHI="dummy"   ;;
  esac
  if [ -f /etc/redhat-release ]; then
    case "`cat /etc/redhat-release`" in
      *CentOS*);  export DISTRIBUTE="centos" ;;
      *Red*);     export DISTRIBUTE="redhat" ;;
      *);         export DISTRIBUTE="dummy"  ;;
    esac
  else
    case "`uname -a`" in
      *Ubuntu*);  export DISTRIBUTE="ubuntu" ;;
      *arm64*);   export DISTRIBUTE="arm64"  ;;
      *);         export DISTRIBUTE="dummy"  ;;
    esac
  fi
else
  export ARCHI="dummy"
  export DISTRIBUTE="dummy"
fi

if [ ! $reattach_to_user_namespace ] && [ $ARCHI = darwin ]; then
  export reattach_to_user_namespace=1
fi

# HOST
if [ -x /bin/hostname ]; then
  export HOST=`hostname`
fi;
export host=`echo $HOST | sed -e 's/\..*//'`

######## path
#
#
#
typeset -gx -U PATH
typeset -gx -U FPATH
# An inherited FPATH can point at another zsh version's functions dir; drop missing dirs and add this zsh's own.
fpath=(${module_path[1]/\/lib\//\/share\/}/functions(N-/) ${^fpath}(N-/))
#
#
#

export PATH=$HOME/bin:$HOME/sbin:$HOME/.local/bin:/opt/local/sbin:/opt/local/bin:/usr/local/bin:/usr/local/sbin:/bin:/sbin:/usr/bin:/usr/sbin:$PATH
export MANPATH=$HOME/share/man:/usr/local/man:/usr/local/share/man:/usr/X11/man:/usr/share/man:$MANPATH

if [ $ARCHI = darwin ]; then
  export LANG=ja_JP.UTF-8
  export LC_ALL=ja_JP.UTF-8

  export EDITOR=vim

  export MANPATH=$MANPATH:$HOME/share/man
  export MANPATH=$MANPATH:/usr/local/man:/usr/local/share/man:/usr/share/man
  export MANPATH=/Developer/usr/share/man:$MANPATH
  export MANPATH=/usr/local/man:/usr/local/share/man:/usr/share/man:$MANPATH
  export MANPATH=/usr/share/man:/usr/X11/man:$MANPATH
  export MANPATH=/opt/local/man:$MANPATH
  export MANPATH=/opt/local/libexec/gnubin/man:/usr/local/opt/coreutils/libexec/gnubin/man:$MANPATH

  export PATH=$HOME/.nodebrew/current/bin:$PATH
  export PATH=$HOME/.yarn/bin:$HOME/.config/yarn/global/node_modules/.bin:$PATH
  export PATH=/Developer/usr/bin/:/opt/local/lib/mysql5/bin:/opt/local/lib/mysql8/bin:$PATH
  export PATH=/usr/local/luajit/bin/:$PATH
  export PATH=/usr/local/opt/gettext/bin:$PATH

  export PATH=/opt/local/libexec/gnubin:/usr/local/opt/coreutils/libexec/gnubin:$PATH

  export DISPLAY=:0.0
  export MAKEOPTS="-j4"

  export BOOST_ROOT=$HOME/include/boost:/opt/local/include/boost:$BOOST_ROOT

  export C_INCLUDE_PATH=/opt/local/include:$C_INCLUDE_PATH
  export CPLUS_INCLUDE_PATH=/opt/local/include:$HOME/include:$CPLUS_INCLUDE_PATH
  unset DYLD_LIBRARY_PATH
  unset LD_LIBRARY_PATH
fi
if [ $ARCHI = linux ]; then
  export LANG=en_US.UTF-8
  export EDITOR="vim"
  export MAKEOPTS="-j12"
fi
if [ $DISTRIBUTE = centos ]; then
  export LC_CTYPE=en_US.UTF-8
  export LC_ALL=en_US.UTF-8
fi

# begin cofigures
#
#
# use the same Emacs keybind
bindkey -e
limit coredumpsize 10240000

# Report show detail a processing if passed over 5 seconds.
REPORTTIME=5

# autoload
autoload -Uz run-help
autoload -Uz add-zsh-hook
autoload -Uz colors && colors
autoload -Uz compinit && compinit -u
autoload -Uz is-at-least

# less
export LESSCHARSET=utf-8
export PAGER='less'
export LESS='--tabs=4 -q --no-init --LONG-PROMPT --ignore-case -R '
export LESSOPEN='| src-hilite-lesspipe.sh %s'

# gsutil
export PATH=$PATH:$HOME/lib/gsutil


### zsh

export FPATH=~/.zsh-completions_ext:$FPATH


### PHP ###

if [[ -s "$HOME/.phpenv/bin/phpenv" ]]; then
    export PATH="$HOME/.phpenv/bin:$PATH"
fi


### ruby ###

if [[ -s "$HOME/.rbenv/bin/rbenv" ]]; then
    # This loads rbenv
    export RBENV_ROOT=$HOME/.rbenv
    export PATH="$RBENV_ROOT/shims:$RBENV_ROOT/bin:$PATH"
    eval "$(rbenv init -)"
    export RUBY_EXE=`rbenv which ruby`
elif [[ -s "/usr/local/bin/rbenv" ]]; then
    export RBENV_ROOT=/usr/local/opt/rbenv
fi

### perl ###

if [[ -s $HOME/perl5/perlbrew/bin/perlbrew ]]; then

    source $HOME/perl5/perlbrew/bin/perlbrew

elif [[ -s $HOME/.plenv/bin/plenv ]]; then

    export PLENV_ROOT=$HOME/.plenv
    export PATH=$PLENV_ROOT/bin:$PATH
    eval "$(plenv init -)"
fi

PATH="$HOME/perl5/bin${PATH:+:${PATH}}"; export PATH;
PERL5LIB="$HOME/perl5/lib/perl5${PERL5LIB:+:${PERL5LIB}}"; export PERL5LIB;
PERL_LOCAL_LIB_ROOT="$HOME/perl5${PERL_LOCAL_LIB_ROOT:+:${PERL_LOCAL_LIB_ROOT}}"; export PERL_LOCAL_LIB_ROOT;
PERL_MB_OPT="--install_base \"$HOME/perl5\""; export PERL_MB_OPT;
PERL_MM_OPT="INSTALL_BASE=$HOME/perl5"; export PERL_MM_OPT;

### java ###

if [[ -s "/usr/libexec/java_home" ]]; then
    export JAVA_HOME=`/usr/libexec/java_home -v 17.0`
    export JAVA=$JAVA_HOME/bin
    export PATH=${JAVA_HOME}/bin:${PATH}
    alias javac='javac -J-Dfile.encoding=UTF-8'
    alias java='java -Dfile.encoding=UTF-8'
    alias jdb='jdb -J-Dfile.encoding=UTF-8'
    # export STUDIO_JDK=/Library/Java/JavaVirtualMachines/jdk1.8.0_102.jdk
fi


### scala ###

# export REBEL_HOME=/usr/local/share/jrebel
# export PATH=$REBEL_HOME/bin:$PATH
# export PLAY_HOME=/usr/local/share/play
# export PATH=$PLAY_HOME:$PATH
# alias sbt='JAVA_OPT="-XX:+CMSClassUnloadingEnabled -XX:MaxPermSize=2048M -Xmx2048M -Xmx1024M -Xss128M" sbt'
export SBT_OPTS="-Xmx1024m -Xms512m -Xss128m -Dfile.encoding=UTF8"
# export SBT_OPTS="-Xmx4096m -Xms2048m -Xss256m -Dfile.encoding=UTF8"

## #nodejs ###

if [[ -o interactive || -o login ]]; then
  if [[ -f ~/.nvm/nvm.sh ]]; then
    source ~/.nvm/nvm.sh
  fi
  if [[ -f /opt/local/share/nvm/init-nvm.sh ]]; then
    source /opt/local/share/nvm/init-nvm.sh
  fi
fi


export NODE_OPTIONS="--max-old-space-size=1024 --max_old_space_size=1024"

### haskell ###

export CABAL_HOME=~/.cabal
export PATH=$CABAL_HOME/bin:$PATH
export MANPATH=$CABAL_HOME/share:$MANPATH


### golang ###

# if [[ -s "$HOME/.gvm/scripts/gvm" ]]; then
#     source "$HOME/.gvm/scripts/gvm"
# fi

### Elixir
# if [[ -s "$HOME/.exenv/bin" ]]; then
#     export PATH="$HOME/.exenv/bin:$PATH"; eval "$(exenv init -)"
# fi
export GOBIN=$HOME/go/bin

### Dart Flutter

# export PATH=$PATH:/usr/lib/dart/bin
# export PATH=$PATH:/usr/local/flutter/bin
# export PATH=$PATH:$HOME/flutter/bin
export PATH=$PATH:$HOME/.pub-cache/bin

### Rust

if [[ -s "$HOME/.cargo/env" ]]; then
    source "$HOME/.cargo/env"
fi


### python ###

# if pythonbrew < not use
#[[ -s $HOME/.pythonbrew/etc/bashrc ]] && source $HOME/.pythonbrew/etc/bashrc

# path
# Unset PYTHON_HOME would put a bare /bin ahead of /opt/local/bin.
if [[ -n $PYTHON_HOME ]]; then
  export PATH=$PYTHON_HOME/bin:$PATH
  export MANPATH=$PYTHON_HOME/share/man:$MANPATH
fi

# python settings
export PYTHONIOENCODING=UTF-8

# Import virtualenvwrapper
export WORKON_HOME=$HOME/.virtualenvs
# virtualenvwrapper
if [[ -o interactive || -o login ]]; then
  if command -v virtualenvwrapper.sh &> /dev/null; then
    source "$(command -v virtualenvwrapper.sh)" 2>/dev/null
  fi
fi

## extra virtualenv
# require
export PIP_REQUIRE_VIRTUALENV=false
# require distribure
export VIRTUALENV_USE_DISTRIBUTE=true
# cached download package
export PIP_DOWNLOAD_CACHE=$HOME/.pip_cache
# package in virtualenv sandbox.
export PIP_RESPECT_VIRTUALENV=true
# Tell pip to create its virtualenvs in $WORKON_HOME.
export PIP_VIRTUALENV_BASE=$WORKON_HOME
export PYTHONSTARTUP=$HOME/.pythonrc.py
export VIRTUAL_ENV_PYTHON_LIB=$VIRTUAL_ENV/lib
# export VIRTUALENVWRAPPER_PYTHON=/opt/homebrew/bin/python3.9

# if [[ -n $VIRTUAL_ENV && -e "${VIRTUAL_ENV}/bin/activate" ]]; then
#   source "${VIRTUAL_ENV}/bin/activate"
# fi

### kubernetest k8s

export PATH="${KREW_ROOT:-$HOME/.krew}/bin:$PATH"

### vscode

export PATH="$PATH:/Applications/Visual Studio Code.app/Contents/Resources/app/bin"

### extra ###

# zsh autojump
if [ -f /opt/local/etc/profile.d/autojump.zsh ]; then
    export FPATH="/opt/local/share/zsh/site-functions:$FPATH"
    . /opt/local/etc/profile.d/autojump.zsh
fi
if [ -f /opt/local/etc/profile.d/autojump.sh ]; then
    export FPATH="$FPATH:/opt/local/share/zsh/site-functions/"
    . /opt/local/etc/profile.d/autojump.sh
fi
if [ -f /usr/share/autojump/autojump.zsh ]; then
    export FPATH="/usr/local/share/zsh/site-functions:$FPATH"
    . /usr/share/autojump/autojump.zsh
fi
if [[ -s /usr/local/bin/brew ]]; then
    if [[ -s $(/usr/local/bin/brew --prefix)/etc/profile.d/autojump.sh ]]; then
        . $(/usr/local/bin/brew --prefix)/etc/profile.d/autojump.sh
    fi
fi
if [[ -s /root/.autojump/etc/profile.d/autojump.sh ]]; then
    source /root/.autojump/etc/profile.d/autojump.sh
fi

# mysettings
source $HOME/.adds_zshenv 2> /dev/null

# direnv hook moved to .zshrc (after .postzshrc) to avoid
# unloading virtualenvwrapper during shell init in tmux

export ASDF_DIR="$HOME/.asdf"
if [ -s "$ASDF_DIR/asdf.sh" ]; then
    \. "$ASDF_DIR/asdf.sh"  # For older asdf versions (git install)
else
    export PATH="${ASDF_DATA_DIR:-$HOME/.asdf}/shims:$PATH"  # For asdf 0.16+ (MacPorts/Homebrew)
fi
[ -s "$ASDF_DIR/completions" ] && fpath=(${ASDF_DIR}/completions $fpath)  # append completions to fpath

# The next line updates PATH for the Google Cloud SDK.
if [ -f "$HOME/google-cloud-sdk/path.zsh.inc" ]; then source "$HOME/google-cloud-sdk/path.zsh.inc"; fi

# The next line enables shell command completion for gcloud.
if [ -f "$HOME/google-cloud-sdk/completion.zsh.inc" ]; then source "$HOME/google-cloud-sdk/completion.zsh.inc"; fi

if [[ -o interactive ]]; then
  if [ -x "$(command -v phantom)" ]; then
    eval "$(phantom completion zsh)"
  fi
fi


# zplug: # git clone https://github.com/zplug/zplug $ZPLUG_HOME
export ZPLUG_HOME=~/.zplug

if [ -e /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh ]; then
  . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
  # tmux panes inherit that script's guard, so it skips PATH there; give Nix the same place everywhere.
  export PATH=$HOME/.nix-profile/bin:/nix/var/nix/profiles/default/bin:$PATH
fi

# end
#
#
#
#

# history settings moved to .zshrc to avoid duplication
# Only environment variables should be set here
export HISTFILE=$HOME/.zsh_history


# ECC observer tuning (= timeout 300s to reduce Haiku analysis timeout rate)
export ECC_OBSERVER_TIMEOUT_SECONDS=300

# Claude Code: never kill background shells (dev servers, tests) when memory runs low.
# Without this, Claude Code stops them while a session is idle and tells the session
# not to restart them until the user asks, so long-running work silently stalls.
# Claude Code reads it only at startup, so it lives here (every zsh, login or not,
# interactive or not, tmux panes included). ~/.claude/settings.json env sets it too.
export CLAUDE_CODE_DISABLE_BG_SHELL_PRESSURE_REAP=1

# CCB startup and local socket budgets are separate from hook timeouts.
export CCB_STARTUP_TRANSACTION_TIMEOUT_S=120
export CCB_CCBD_CLIENT_TIMEOUT_S=30

# /etc/zprofile (path_helper) reorders PATH in login shells, which every tmux pane is; .zprofile restores this.
ZSHENV_PATH=$PATH
