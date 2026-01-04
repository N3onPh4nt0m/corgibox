package main

import (
	"fmt"
	"os"
	_ "unsafe"

	"grpc_server"

	"github.com/matsuridayo/libneko/neko_common"
	"github.com/sagernet/sing-box/constant"
)

func main() {
	fmt.Println("sing-box:", constant.Version, "CorgiBox:", neko_common.Version_neko)
	fmt.Println()

	// nekobox_core - always run in gRPC mode for CorgiBox
	// os.Args is used by RunCore for argument parsing (os.Args accessed inside RunCore)
	_ = os.Args // Ensure os is used
	neko_common.RunMode = neko_common.RunMode_NekoBox_Core
	grpc_server.RunCore(setupCore, &server{})
}
