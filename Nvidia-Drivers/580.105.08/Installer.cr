class Target < ISM::Software

    def build
        super

        runMakeCommand( arguments: "KERNEL_UNAME=#{mainKernelName}",
                    path: "#{sourcePath}/#{option(name: "Kernel-Open") ? "kernel-open" : "kernel"}")
    end

    def prepareInstallation
        super

        if !option(name: "32Bits")
            deleteDirectory(path: "#{sourcePath}/usr/lib32")
        end

        if !option(name: "Settings")
            deleteDirectory(path: "#{sourcePath}/usr/share/applications")
            deleteDirectory(path: "#{sourcePath}/usr/share/pixmaps")
        end

    end

end
