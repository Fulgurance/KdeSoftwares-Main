class Target < ISM::Software

    def prepare
        @buildDirectory = true
        super
    end
    
    def configure
        super

        runCmakeCommand(arguments:  "-DCMAKE_INSTALL_PREFIX=/usr                                                                                            \
                                    -DCMAKE_BUILD_TYPE=Release                                                                                              \
                                    -DBUILD_TESTING=OFF                                                                                                     \
                                    -DFORCE_NOT_REQUIRED_DEPENDENCIES=\"LibSpectre;CHM;LibZip;DjVuLibre;EPub;QMobipocket;Discount;Poppler;TIFF;KExiv2Qt6\"  \
                                    -Wno-dev                                                                                                                \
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

        replaceFileText(path:       "#{stagedPath}usr/share/applications/org.kde.okular.desktop",
                        text:       "Categories=Qt;KDE;Graphics;Office;Viewer;",
                        newText:    "Categories=Qt;KDE;Graphics;Viewer;")
    end

end
