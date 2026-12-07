BEGIN {
    pink = "#ff8fa3"; red1 = "#ff4d6d"; red2 = "#e03a58"
    soft = "#c9a9b0"; gray = "#888888"
    boxes = "[│┌┐└┘├┤┬┴┼─]+"
}

{
    line = $0

    if (NR <= 6) color = pink
    else if (index(line, "┤")) color = red1
    else if (line ~ /Morning|Noon|Evening|Night/) color = red2
    else if (line ~ /Follow|wttr/) color = gray
    else color = soft

    gsub(/&/, "\\&amp;", line)
    gsub(/</, "\\&lt;", line)
    gsub(/>/, "\\&gt;", line)

    result = ""
    while (match(line, boxes)) {
        result = result substr(line, 1, RSTART - 1) \
            "<span foreground=\"" red1 "\">" \
            substr(line, RSTART, RLENGTH) "</span>"
        line = substr(line, RSTART + RLENGTH)
    }

    print "<span foreground=\"" color "\">" result line "</span>"
}
