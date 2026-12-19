lfcd() {
    z "$(\lf -print-last-dir "$@")" 
}

# cdls() {
#     z "$@" && eza -1F --sort=type --color=always --icons=always; 
# }

# Activate ESP-IDF v6.1
function idfon() {
    source "$HOME/.espressif/v6.1/esp-idf/export.sh"
}

# Build ESP-IDF project
function idfbuild() {
    idf.py build
}

# Flash firmware and open serial monitor
function idfflash() {
    idf.py flash monitor
}

# Open ESP-IDF configuration menu
function idfconfig() {
    idf.py menuconfig
}

mknote() {
    name=$(date +'%Y-%m-%d')
    mkdir $name
    cd $name
    cp /Users/dom/.local/dots/misc/template_notes.tex ./$name.tex
    nvim $name.tex
}
