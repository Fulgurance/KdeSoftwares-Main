class Target < ISM::Software

    def prepare
        @buildDirectory = true
        super
    end

    def configure
        super

        runCmakeCommand(arguments:  "-DCMAKE_INSTALL_PREFIX=/usr                       \
                                    -DCMAKE_BUILD_TYPE=Release                         \
                                    -DPython3_EXECUTABLE=#{get(variable: "PYTHON")}    \
                                    -DBUILD_TESTING=OFF                                \
                                    -Wno-dev                                           \
                                    ..",
                        path:       buildPath)
    end

    def build
        super

        runMakeCommand(path: buildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       buildPath)
    end

end
