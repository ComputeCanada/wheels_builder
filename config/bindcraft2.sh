PRE_BUILD_COMMANDS='sed -i "s/version = \"1.0.1\"/version = \"$VERSION\"/" pyproject.toml'
PACKAGE_DOWNLOAD_ARGUMENT="git+https://github.com/PacesaLab/BindCraft2.git@v${VERSION:?version required}"
