# config.nu
#
# Installed by:
# version = "0.109.1"
#
# This file is used to override default Nushell settings, define
# (or import) custom commands, or run any other startup tasks.
# See https://www.nushell.sh/book/configuration.html
#
# Nushell sets "sensible defaults" for most configuration settings, 
# so your `config.nu` only needs to override these defaults if desired.
#
# You can open this file in your default editor using:
#     config nu
#
# You can also pretty-print and page through the documentation for configuration
# options using:
#     config nu --doc | nu-highlight | less -R
let carapace_completer = {|spans|
carapace $spans.0 nushell ...$spans | from json
}
$env.config = {
    show_banner: false,
    completions: {
    case_sensitive: true # case-sensitive completions
    quick: true    # set to false to prevent auto-selecting completions
    partial: true    # set to false to prevent partial filling of the prompt
    algorithm: "fuzzy"    # prefix or fuzzy
    external: {
    # set to false to prevent nushell looking into $env.PATH to find more suggestions
        enable: false
    # set to lower can improve completion performance at the cost of omitting some options
        max_results: 100 
        completer: $carapace_completer # check 'carapace_completer' 
        }
    }
    color_config: {
      # La couleur du séparateur définit la bordure du tableau
      # Le code hexadécimal pour un bordeaux classique est environ #800020
      separator: "#800071"
      
      # Si vous voulez aussi que les headers et les indices (#) soient assortis
      header: { fg: "#a70094" attr: "b" }
      row_index:{ fg: "#a70094" attr: "b" }
    }

    table: {
      mode: "rounded" # Vous pouvez choisir 'thin', 'heavy', 'rounded', etc.
    }
}