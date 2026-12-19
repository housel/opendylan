Module: unicode-data-generator
Synopsis: UCD properties
Author: Ingo Albrecht <prom@berlin.ccc.de>
Copyright:    Original Code is Copyright (c) 2014 Dylan Hackers
              All rights reserved.
License:      See License.txt in this distribution for details.

// Property Type as described in Unicode Technical Report #23
define constant <ucd-property-type>
  = one-of(#"catalog", #"enumeration", #"binary", #"string",
	   #"numeric", #"miscellaneous");

/* All defined properties (indexed by their native name) */
define constant $ucd-properties-by-native-name = make(<string-table>);

/* Objects describing a single property */
define class <ucd-property> (<object>)
  constant slot ucd-property-name :: <string>,
    required-init-keyword: name:;
  constant slot ucd-property-type :: <ucd-property-type> = #"miscellaneous",
    init-keyword: type:;
  constant slot ucd-property-native-name :: <string>,
    required-init-keyword: native-name:;
  constant slot ucd-property-known? :: <boolean> = #t,
    init-keyword: known?:;
end class;

/* Gets a property by its native name */
define function ucd-property-by-native-name
    (native-name :: <string>)
 => (property :: <ucd-property>);
  let property
    = element($ucd-properties-by-native-name, native-name, default: #f);
  unless (property)
    property := make(<ucd-property>,
                     name: native-name,
                     native-name: native-name,
                     known?: #f);
    format-out("\nUnknown property %s\n", native-name);
    element($ucd-properties-by-native-name, native-name) := property;
  end;
  property;
end function;

/* Definition macro for properties */
define macro ucd-property-definer
  { define ucd-property ?name:name (?native-name:expression) ?others:* end }
    => { define constant "$ucd-" ## ?name ## "-property"
           = make(<ucd-property>, name: ?"name", native-name: ?native-name,
		  ?others);
         begin
	   element($ucd-properties-by-native-name, ?native-name)
	     := "$ucd-" ## ?name ## "-property";
	 end }
end macro;

// General properties
define ucd-property name ("Name") end;
define ucd-property name-alias ("Name_Alias") end;
define ucd-property blk ("Block")
  type: #"catalog"
end;
define ucd-property age ("Age")
  type: #"catalog"
end;
define ucd-property general-category ("General_Category")
  type: #"enumeration"
end;
define ucd-property script ("Script")
  type: #"catalog"
end;
define ucd-property script-extensions ("Script_Extensions") end;
define ucd-property white-space? ("White_Space")
  type: #"binary"
end;
define ucd-property alphabetic? ("Alphabetic")
  type: #"binary"
end;
define ucd-property hst ("Hangul_Syllable_Type")
  type: #"enumeration"
end;
define ucd-property nchar? ("Noncharacter_Code_Point")
  type: #"binary"
end;
define ucd-property di? ("Default_Ignorable_Code_Point")
  type: #"binary"
end;
define ucd-property deprecated? ("Deprecated")
  type: #"binary"
end;
define ucd-property loe? ("Logical_Order_Exception")
  type: #"binary"
end;
define ucd-property variation-selector? ("Variation_Selector")
  type: #"binary"
end;

// Case properties
define ucd-property uppercase? ("Uppercase")
  type: #"binary"
end;
define ucd-property lowercase? ("Lowercase")
  type: #"binary"
end;
define ucd-property lowercase-mapping ("Lowercase_Mapping")
  type: #"string"
end;
define ucd-property titlecase-mapping ("Titlecase_Mapping")
  type: #"string"
end;
define ucd-property uppercase-mapping ("Uppercase_Mapping")
  type: #"string"
end;
define ucd-property case-folding ("Case_Folding")
  type: #"string"
end;
define ucd-property slc ("Simple_Lowercase_Mapping")
  type: #"string"
end;
define ucd-property stc ("Simple_Titlecase_Mapping")
  type: #"string"
end;
define ucd-property suc ("Simple_Uppercase_Mapping")
  type: #"string"
end;
define ucd-property scf ("Simple_Case_Folding")
  type: #"string"
end;
define ucd-property soft-dotted? ("Soft_Dotted")
  type: #"binary"
end;
define ucd-property cased? ("Cased")
  type: #"binary"
end;
define ucd-property case-ignorable? ("Case_Ignorable")
  type: #"binary"
end;
define ucd-property cwl? ("Changes_When_Lowercased")
  type: #"binary"
end;
define ucd-property cwu? ("Changes_When_Uppercased")
  type: #"binary"
end;
define ucd-property cwt? ("Changes_When_Titlecased")
  type: #"binary"
end;
define ucd-property cwcf? ("Changes_When_Casefolded")
  type: #"binary"
end;
define ucd-property cwcm? ("Changes_When_Casemapped")
  type: #"binary"
end;

// Emoji properties
define ucd-property emoji? ("Emoji")
  type: #"binary"
end;
define ucd-property epres? ("Emoji_Presentation")
  type: #"binary"
end;
define ucd-property emod? ("Emoji_Modifier")
  type: #"binary"
end;
define ucd-property ebase? ("Emoji_Modifier_Base")
  type: #"binary"
end;
define ucd-property ecomp? ("Emoji_Component")
  type: #"binary"
end;
define ucd-property extpict? ("Extended_Pictographic")
  type: #"binary"
end;

// Hieroglyphic properties
define ucd-property keh-hg ("kEH_HG")
  type: #"string"
end;
define ucd-property keh-ifao ("kEH_IFAO")
  type: #"string"
end;
define ucd-property keh-jsesh ("kEH_JSesh")
  type: #"string"
end;
define ucd-property keh-cat ("kEH_Cat")
  type: #"string"
end;
define ucd-property keh-desc ("kEH_Desc")
  type: #"string"
end;
define ucd-property keh-nomirror? ("kEH_NoMirror")
  type: #"binary"
end;
define ucd-property keh-norotate? ("kEH_NoRotate")
  type: #"binary"
end;

// Numeric properties
define ucd-property numeric-value ("Numeric_Value")
  type: #"numeric"
end;
define ucd-property numeric-type ("Numeric_Type")
  type: #"enumeration"
end;
define ucd-property hex-digit? ("Hex_Digit")
  type: #"binary"
end;
define ucd-property ascii-hex-digit? ("ASCII_Hex_Digit")
  type: #"binary"
end;

// Normalization
define ucd-property ccc ("Canonical_Combining_Class")
  type: #"numeric"
end;
define ucd-property dm ("Decomposition_Mapping")
  type: #"string"
end;
define ucd-property ce? ("Composition_Exclusion")
  type: #"binary"
end;
define ucd-property comp-ex? ("Full_Composition_Exclusion")
  type: #"binary"
end;
define ucd-property dt ("Decomposition_Type")
  type: #"enumeration"
end;
define ucd-property nfc-qc ("NFC_Quick_Check")
  type: #"enumeration"
end;
define ucd-property nfkc-qc ("NFKC_Quick_Check")
  type: #"enumeration"
end;
define ucd-property nfd-qc ("NFD_Quick_Check")
  type: #"enumeration"
end;
define ucd-property nfkd-qc ("NFKD_Quick_Check")
  type: #"enumeration"
end;
define ucd-property xo-nfc? ("Expands_On_NFC")// (deprecated)
  type: #"binary"
end;
define ucd-property xo-nfd? ("Expands_On_NFD") // (deprecated)
  type: #"binary"
end;
define ucd-property xo-nfkc? ("Expands_On_NFKC") // (deprecated)
  type: #"binary"
end;
define ucd-property xo-nfkd? ("Expands_On_NFKD") // (deprecated)
  type: #"binary"
end;
define ucd-property nfkc-cf ("NFKC_Casefold")
  type: #"string"
end;
define ucd-property cwkcf? ("Changes_When_NFKC_Casefolded")
  type: #"binary"
end;
define ucd-property nfkc-scf ("NFKC_Simple_Casefold")
  type: #"string"
end;

// Shaping and Rendering properties
define ucd-property join-c? ("Join_Control")
  type: #"binary"
end;
define ucd-property jg ("Joining_Group")
  type: #"enumeration"
end;
define ucd-property jt ("Joining_Type")
  type: #"enumeration"
end;
define ucd-property mcm? ("Modifier_Combining_Mark")
  type: #"binary"
end;
define ucd-property vo ("Vertical_Orientation")
  type: #"enumeration"
end;
define ucd-property ea ("East_Asian_Width")
  type: #"enumeration"
end;
define ucd-property pcm? ("Prepended_Concatenation_Mark")
  type: #"binary"
end;

// Bidirectional properties
define ucd-property bidi-class ("Bidi_Class")
  type: #"enumeration"
end;
define ucd-property bidi-control? ("Bidi_Control")
  type: #"binary"
end;
define ucd-property bidi-mirrored? ("Bidi_Mirrored")
  type: #"binary"
end;
define ucd-property bidi-mirroring-glyph ("Bidi_Mirroring_Glyph")
  type: #"string"
end;
define ucd-property bidi-paired-bracket ("Bidi_Paired_Bracket")
  type: #"string"
end;
define ucd-property bidi-paired-bracket-type ("Bidi_Paired_Bracket_Type")
  type: #"enumeration"
end;

// Identifiers properties
define ucd-property id-continue? ("ID_Continue")
  type: #"binary"
end;
define ucd-property id-start? ("ID_Start")
  type: #"binary"
end;
define ucd-property xid-continue? ("XID_Continue")
  type: #"binary"
end;
define ucd-property xid-start? ("XID_Start")
  type: #"binary"
end;
define ucd-property id-compat-math-continue? ("ID_Compat_Math_Continue")
  type: #"binary"
end;
define ucd-property id-compat-math-start? ("ID_Compat_Math_Start")
  type: #"binary"
end;
define ucd-property pattern-syntax? ("Pattern_Syntax")
  type: #"binary"
end;
define ucd-property pattern-white-space? ("Pattern_White_Space")
  type: #"binary"
end;

// Segmentation properties
define ucd-property line-break ("Line_Break")
  type: #"enumeration"
end;
define ucd-property grapheme-cluster-break ("Grapheme_Cluster_Break")
  type: #"enumeration"
end;
define ucd-property sentence-break ("Sentence_Break")
  type: #"enumeration"
end;
define ucd-property word-break ("Word_Break")
  type: #"enumeration"
end;

// CJK properties
define ucd-property ideographic? ("Ideographic")
  type: #"binary"
end;
define ucd-property unified_ideograph? ("Unified_Ideograph")
  type: #"binary"
end;
define ucd-property radical? ("Radical")
  type: #"binary"
end;
define ucd-property ids-unary-operator? ("IDS_Unary_Operator")
  type: #"binary"
end;
define ucd-property ids-binary-operator? ("IDS_Binary_Operator")
  type: #"binary"
end;
define ucd-property ids-trinary-operator? ("IDS_Trinary_Operator")
  type: #"binary"
end;
define ucd-property unicode-radical-stroke ("Unicode_Radical_Stroke") end;
define ucd-property equideo ("Equivalent_Unified_Ideograph")
  type: #"string"
end;

// Miscellaneous properties
define ucd-property math? ("Math")
  type: #"binary"
end;
define ucd-property quotation-mark? ("Quotation_Mark")
  type: #"binary"
end;
define ucd-property dash? ("Dash")
  type: #"binary"
end;
define ucd-property hyphen? ("Hyphen") // (deprecated, stabilized)
  type: #"binary"
end;
define ucd-property sentence-terminal? ("Sentence_Terminal")
  type: #"binary"
end;
define ucd-property terminal-punctuation? ("Terminal_Punctuation")
  type: #"binary"
end;
define ucd-property diacritic? ("Diacritic")
  type: #"binary"
end;
define ucd-property extender? ("Extender")
  type: #"binary"
end;
define ucd-property grapheme-base? ("Grapheme_Base")
  type: #"binary"
end;
define ucd-property grapheme-extend? ("Grapheme_Extend")
  type: #"binary"
end;
define ucd-property grapheme-link? ("Grapheme_Link") // (deprecated)
  type: #"binary"
end;
define ucd-property unicode-1-name ("Unicode_1_Name") end; // (obsolete)
define ucd-property iso-comment ("ISO_Comment") end; // (deprecated, stabilized)
define ucd-property regional-indicator? ("Regional_Indicator")
  type: #"binary"
end;
define ucd-property incb ("Indic_Conjunct_Break")
  type: #"enumeration"
end;
define ucd-property inpc ("Indic_Positional_Category")
  type: #"enumeration"
end;
define ucd-property insc ("Indic_Syllabic_Category")
  type: #"enumeration"
end;

// Contributory Properties
define ucd-property oalpha? ("Other_Alphabetic")
  type: #"binary"
end;
define ucd-property odi? ("Other_Default_Ignorable_Code_Point")
  type: #"binary"
end;
define ucd-property ogr-ext? ("Other_Grapheme_Extend")
  type: #"binary"
end;
define ucd-property other-id-start? ("Other_ID_Start")
  type: #"binary"
end;
define ucd-property other-id-continue? ("Other_ID_Continue")
  type: #"binary"
end;
define ucd-property other-lowercase? ("Other_Lowercase")
  type: #"binary"
end;
define ucd-property other-math? ("Other_Math")
  type: #"binary"
end;
define ucd-property other-uppercase? ("Other_Uppercase")
  type: #"binary"
end;
define ucd-property jamo-short-name ("Jamo_Short_Name") end;
