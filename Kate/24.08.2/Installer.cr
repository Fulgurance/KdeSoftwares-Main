class Target < ISM::Software

    def prepare
        @buildDirectory = true
        super
    end
    
    def configure
        super

        runCmakeCommand(arguments:  "-DCMAKE_INSTALL_PREFIX=/usr    \
                                    -DCMAKE_BUILD_TYPE=Release      \
                                    -DBUILD_TESTING=OFF             \
                                    -DBUILD_kwrite=OFF              \
                                    -Wno-dev                        \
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

        replaceFileText(path:       "#{stagedPath}usr/share/applications/org.kde.kate.desktop",
                        text:       "Categories=Qt;KDE;Utility;TextEditor;Development;",
                        newText:    "Categories=Qt;KDE;Utility;TextEditor;")

        if option(name: "MultipleInstances")
            replaceFileText(path:       "#{stagedPath}usr/share/applications/org.kde.kate.desktop",
                            text:       "Exec=kate -b %U",
                            newText:    "Exec=kate -n")
        end
    end

end
