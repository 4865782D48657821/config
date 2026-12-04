{ palette }:
{ ... }:
let c = palette;
in {
  xdg.configFile."glow/sapper.json".text = builtins.toJSON {
    document = { color = c.white; margin = 2; block_prefix = "\n"; block_suffix = "\n"; };
    paragraph.block_suffix = "\n";
    heading = { color = c.redLight; bold = true; block_suffix = "\n"; };
    h1 = { color = c.redLight; bold = true; };
    h2 = { color = c.redLight; bold = true; };
    h3 = { color = c.white; bold = true; };
    h4 = { color = c.white; bold = true; };
    h5 = { color = c.white; bold = true; };
    h6 = { color = c.muted; bold = true; };
    strong.bold = true;
    emph.italic = true;
    strikethrough.crossed_out = true;
    block_quote = { color = c.muted; indent = 1; indent_token = "│ "; };
    list.level_indent = 2;
    item.block_prefix = "• ";
    enumeration.block_prefix = ". ";
    hr = { color = c.border; format = "\n──────────────────────────────\n"; };
    # Keep link labels, suppress the extra printed destination URL.
    link.format = ''{{ "" }}'';
    link_text = { color = c.redLight; underline = true; };
    image.format = ''{{ "" }}'';
    image_text = { color = c.muted; format = "{{.text}}"; };
    code = { color = c.green; background_color = c.panel; };
    code_block = {
      color = c.white; margin = 2;
      chroma = {
        text.color = c.white;
        comment.color = c.muted;
        keyword.color = c.redLight;
        literal_string.color = c.green;
        literal_number.color = c.yellow;
        name.color = c.white;
        operator.color = c.muted;
      };
    };
    html_block.format = ''{{ "" }}'';
    html_span.format = ''{{ "" }}'';
  };
}
