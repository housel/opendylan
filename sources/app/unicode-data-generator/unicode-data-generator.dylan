Module: unicode-data-generator
Synopsis: Main file
Author: Ingo Albrecht <prom@berlin.ccc.de>
Copyright:    Original Code is Copyright (c) 2014 Dylan Hackers
              All rights reserved.
License:      See License.txt in this distribution for details.

define function message(#rest args)
 => ();
  apply(format-out, args);
  force-out();
end function;

define command-line <ucd-command-line> ()
  option ucd-names? :: <boolean>,
      names: #("names"),
      help: "Enable name table generation";
end command-line;

define function generator (cmd :: <ucd-command-line>)
  let ucd = make(<ucd-database>);

  // load currently-supported files
  ucd-load-blocks(ucd, "Blocks.txt");
  ucd-load-unicodedata(ucd, "UnicodeData.txt");
  ucd-load-proplist(ucd, "PropList.txt");
  ucd-load-proplist(ucd, "DerivedCoreProperties.txt");
  ucd-load-proplist(ucd, "DerivedNormalizationProps.txt");

  // resolve references
  ucd-resolve-simple-case-mappings(ucd);

  if (cmd.ucd-names?)
    // optimize representations
    ucd-optimize-names(ucd);

    // generate output
    ucd-generate-character-name(ucd, "ud-names.dylan");
  end if;
end function;

define function main (name :: <string>, arguments :: <vector>)
  block ()
    let cmd = make(<ucd-command-line>, help: "Unicode data generator");
    parse-command-line(cmd, arguments);
    generator(cmd);
  exception (err :: <abort-command-error>)
    format-err("%s", err);
    exit-application(err.exit-status);
  end;

  exit-application(0);
end function main;

main(application-name(), application-arguments());
