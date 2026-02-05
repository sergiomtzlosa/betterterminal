$ cd $HOME
$ sudo apt update && sudo apt install git build-essential
$ curl -OL https://golang.google.cn/dl/go1.9.linux-amd64.tar.gz
$ tar -xf go1.9.linux-amd64.tar.gz
$ mv go go1.9
$ export PATH=$(pwd)/go1.9/bin:$PATH
$ export GOPATH=$(pwd)/go
$ mkdir -p myfolder
$ cd myfolder
$ make
$ go install -v "myfolder..."
$ export PATH=$HOME/go/bin:$PATH
