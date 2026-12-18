Module: unicode-data-generator
Synopsis: UCD properties
Author: Ingo Albrecht <prom@berlin.ccc.de>
Copyright:    Original Code is Copyright (c) 2014 Dylan Hackers
              All rights reserved.
License:      See License.txt in this distribution for details.


/* All defined properties (indexed by their native name) */
define constant $ucd-properties-by-native-name = make(<string-table>);

/* Objects describing a single property */
define class <ucd-property> (<object>)
  constant slot ucd-property-name :: <string>,
    required-init-keyword: name:;
  constant slot ucd-property-native-name :: <string>,
    required-init-keyword: native-name:;
  constant slot ucd-property-known? :: <boolean> = #t,
    init-keyword: known?:;
end class;

/* Gets a property by its native name */
define function ucd-property-by-native-name (native-name :: <string>)
 => ();
  let property = element($ucd-properties-by-native-name, native-name, default: #f);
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
define ucd-property blk ("Block") end;
define ucd-property age ("Age") end;
define ucd-property general-category ("General_Category") end;
define ucd-property script ("Script") end;
define ucd-property script-extensions ("Script_Extensions") end;
define ucd-property white-space ("White_Space") end;
define ucd-property alphabetic ("Alphabetic") end;
define ucd-property hst ("Hangul_Syllable_Type") end;
define ucd-property nchar ("Noncharacter_Code_Point") end;
define ucd-property di ("Default_Ignorable_Code_Point") end;
define ucd-property deprecated ("Deprecated") end;
define ucd-property loe ("Logical_Order_Exception") end;
define ucd-property variation-selector ("Variation_Selector") end;

// Case properties
define ucd-property uppercase ("Uppercase") end;
define ucd-property lowercase ("Lowercase") end;
define ucd-property lowercase-mapping ("Lowercase_Mapping") end;
define ucd-property titlecase-mapping ("Titlecase_Mapping") end;
define ucd-property uppercase-mapping ("Uppercase_Mapping") end;
define ucd-property case-folding ("Case_Folding") end;
define ucd-property slc ("Simple_Lowercase_Mapping") end;
define ucd-property stc ("Simple_Titlecase_Mapping") end;
define ucd-property suc ("Simple_Uppercase_Mapping") end;
define ucd-property scf ("Simple_Case_Folding") end;
define ucd-property soft-dotted ("Soft_Dotted") end;
define ucd-property cased ("Cased") end;
define ucd-property case-ignorable ("Case_Ignorable") end;
define ucd-property cwl ("Changes_When_Lowercased") end;
define ucd-property cwu ("Changes_When_Uppercased") end;
define ucd-property cwt ("Changes_When_Titlecased") end;
define ucd-property cwcf ("Changes_When_Casefolded") end;
define ucd-property cwcm ("Changes_When_Casemapped") end;

// Emoji properties
define ucd-property emoji ("Emoji") end;
define ucd-property epres ("Emoji_Presentation") end;
define ucd-property emod ("Emoji_Modifier") end;
define ucd-property ebase ("Emoji_Modifier_Base") end;
define ucd-property ecomp ("Emoji_Component") end;
define ucd-property extpict ("Extended_Pictographic") end;

// Hieroglyphic properties
define ucd-property keh-hg ("kEH_HG") end;
define ucd-property keh-ifao ("kEH_IFAO") end;
define ucd-property keh-jsesh ("kEH_JSesh") end;
define ucd-property keh-cat ("kEH_Cat") end;
define ucd-property keh-desc ("kEH_Desc") end;
define ucd-property keh-nomirror ("kEH_NoMirror") end;
define ucd-property keh-norotate ("kEH_NoRotate") end;

// Numeric properties
define ucd-property numeric-value ("Numeric_Value") end;
define ucd-property numeric-type ("Numeric_Type") end;
define ucd-property hex-digit ("Hex_Digit") end;
define ucd-property ascii-hex-digit ("ASCII_Hex_Digit") end;

// Normalization
define ucd-property ccc ("Canonical_Combining_Class") end;
define ucd-property dm ("Decomposition_Mapping") end;
define ucd-property ce ("Composition_Exclusion") end;
define ucd-property comp-ex ("Full_Composition_Exclusion") end;
define ucd-property dt ("Decomposition_Type") end;
define ucd-property nfc-qc ("NFC_Quick_Check") end;
define ucd-property nfkc-qc ("NFKC_Quick_Check") end;
define ucd-property nfd-qc ("NFD_Quick_Check") end;
define ucd-property nfkd-qc ("NFKD_Quick_Check") end;
define ucd-property xo-nfc ("Expands_On_NFC") end; // (deprecated)
define ucd-property xo-nfd ("Expands_On_NFD") end; // (deprecated)
define ucd-property xo-nfkc ("Expands_On_NFKC") end; // (deprecated)
define ucd-property xo-nfkd ("Expands_On_NFKD") end; // (deprecated)
define ucd-property nfkc-cf ("NFKC_Casefold") end;
define ucd-property cwkcf ("Changes_When_NFKC_Casefolded") end;
define ucd-property nfkc-scf ("NFKC_Simple_Casefold") end;

// Shaping and Rendering properties
define ucd-property join-c ("Join_Control") end;
define ucd-property jg ("Joining_Group") end;
define ucd-property jt ("Joining_Type") end;
define ucd-property mcm ("Modifier_Combining_Mark") end;
define ucd-property vo ("Vertical_Orientation") end;
define ucd-property ea ("East_Asian_Width") end;
define ucd-property pcm ("Prepended_Concatenation_Mark") end;

// Bidirectional properties
define ucd-property bidi-class ("Bidi_Class") end;
define ucd-property bidi-control ("Bidi_Control") end;
define ucd-property bidi-mirrored ("Bidi_Mirrored") end;
define ucd-property bidi-mirroring-glyph ("Bidi_Mirroring_Glyph") end;
define ucd-property bidi-paired-bracket ("Bidi_Paired_Bracket") end;
define ucd-property bidi-paired-bracket-type ("Bidi_Paired_Bracket_Type") end;

// Identifiers properties
define ucd-property id-continue ("ID_Continue") end;
define ucd-property id-start ("ID_Start") end;
define ucd-property xid-continue ("XID_Continue") end;
define ucd-property xid-start ("XID_Start") end;
define ucd-property id-compat-math-continue ("ID_Compat_Math_Continue") end;
define ucd-property id-compat-math-start ("ID_Compat_Math_Start") end;
define ucd-property pattern-syntax ("Pattern_Syntax") end;
define ucd-property pattern-white-space ("Pattern_White_Space") end;

// Segmentation properties
define ucd-property line-break ("Line_Break") end;
define ucd-property grapheme-cluster-break ("Grapheme_Cluster_Break") end;
define ucd-property sentence-break ("Sentence_Break") end;
define ucd-property word-break ("Word_Break") end;

// CJK properties
define ucd-property ideographic ("Ideographic") end;
define ucd-property unified_ideograph ("Unified_Ideograph") end;
define ucd-property radical ("Radical") end;
define ucd-property ids-unary-operator ("IDS_Unary_Operator") end;
define ucd-property ids-binary-operator ("IDS_Binary_Operator") end;
define ucd-property ids-trinary-operator ("IDS_Trinary_Operator") end;
define ucd-property unicode-radical-stroke ("Unicode_Radical_Stroke") end;
define ucd-property equideo ("Equivalent_Unified_Ideograph") end;

// Miscellaneous properties
define ucd-property math ("Math") end;
define ucd-property quotation-mark ("Quotation_Mark") end;
define ucd-property dash ("Dash") end;
define ucd-property hyphen ("Hyphen") end; // (deprecated, stabilized)
define ucd-property sentence-terminal ("Sentence_Terminal") end;
define ucd-property terminal-punctuation ("Terminal_Punctuation") end;
define ucd-property diacritic ("Diacritic") end;
define ucd-property extender ("Extender") end;
define ucd-property grapheme-base ("Grapheme_Base") end;
define ucd-property grapheme-extend ("Grapheme_Extend") end;
define ucd-property grapheme-link ("Grapheme_Link") end;   // (deprecated)
define ucd-property unicode-1-name ("Unicode_1_Name") end; // (obsolete)
define ucd-property iso-comment ("ISO_Comment") end; // (deprecated, stabilized)
define ucd-property regional-indicator ("Regional_Indicator") end;
define ucd-property incb ("Indic_Conjunct_Break") end;
define ucd-property inpc ("Indic_Positional_Category") end;
define ucd-property insc ("Indic_Syllabic_Category") end;

// Contributory Properties
define ucd-property oalpha ("Other_Alphabetic") end;
define ucd-property odi ("Other_Default_Ignorable_Code_Point") end;
define ucd-property ogr-ext ("Other_Grapheme_Extend") end;
define ucd-property other-id-start ("Other_ID_Start") end;
define ucd-property other-id-continue ("Other_ID_Continue") end;
define ucd-property other-lowercase ("Other_Lowercase") end;
define ucd-property other-math ("Other_Math") end;
define ucd-property other-uppercase ("Other_Uppercase") end;
define ucd-property jamo-short-name ("Jamo_Short_Name") end;
