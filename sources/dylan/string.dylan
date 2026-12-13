Module:    internal
Author:    Jonathan Bachrach
Copyright:    Original Code is Copyright (c) 1995-2004 Functional Objects, Inc.
              All rights reserved.
License:      See License.txt in this distribution for details.
Warranty:     Distributed WITHOUT WARRANTY OF ANY KIND


// BOOTED: define ... abstract class <string> ... end;


/////////////////
// IMPLEMENTATION
/////////////////


// STRING

//
// AS
//

define sealed inline method as (class == <string>, string :: <string>)
 => (s :: <string>)
  string
end method as;

define method as (class == <string>, collection :: <collection>)
 => (bs :: <byte-string>)
  as(<byte-string>, collection)
end method as;


//
// MAKE
//

define sealed inline method make (class == <string>, #key size = 0, fill = ' ')
 => (result :: <byte-string>)
  make(<byte-string>, size: size, fill: fill)
end method make;

//
// BYTE-STRING
//

// BOOTED: define ... class <byte-string> ... end;

define method make
    (class == <byte-string>,
     #key fill :: <character> = ' ', size :: <integer> = 0)
 => (res :: <byte-string>)
  if (size = 0)
    empty(class)
  else
    system-allocate-repeated-instance
      (<byte-string>, <character>, unbound(), size, fill);
  end if
end method;

define sealed inline method concrete-limited-string-class
    (of == <character>)
 => (type :: singleton(<byte-string>))
  <byte-string>
end method;

define sealed generic string-representation-size (object :: <string>) => (size :: <integer>);

define sealed method size
    (string :: <byte-string>)
 => (size :: <integer>)
 raw-as-integer
   (primitive-utf-8-as-utf-32-size
      (string,
       primitive-repeated-slot-offset(string),
       integer-as-raw(0),
       integer-as-raw(string.string-representation-size)))
end method;

define inline sealed method element
    (string :: <byte-string>, index :: <integer>,
     #key default = unsupplied())
 => (character :: <character>)
  let byte-size = string.string-representation-size;
  let (raw-byte-count :: <raw-integer>, raw-character-count :: <raw-integer>)
    = primitive-skip-valid-utf-8
        (string, primitive-repeated-slot-offset(string), integer-as-raw(0),
	 integer-as-raw(byte-size), integer-as-raw(index));
  let remaining-byte-size = byte-size - raw-as-integer(raw-byte-count);
  if (index = raw-as-integer(raw-character-count) & remaining-byte-size > 0)
    let (_byte-count :: <raw-integer>, codepoint :: <raw-character>)
      = primitive-decode-valid-utf-8
          (string, primitive-repeated-slot-offset(string),
	   raw-byte-count,
	   integer-as-raw(remaining-byte-size));
    primitive-raw-as-character(codepoint)
  elseif (unsupplied?(default))
    element-range-error(string, index)
  else
    check-type(default, <character>)
  end if
end method element;

define inline sealed method element-no-bounds-check
    (string :: <byte-string>, index :: <integer>, #key default)
 => (character :: <character>)
  let byte-size = string.string-representation-size;
  let (raw-byte-count :: <raw-integer>, raw-character-count :: <raw-integer>)
    = primitive-skip-valid-utf-8
        (string, primitive-repeated-slot-offset(string), integer-as-raw(0),
	 integer-as-raw(byte-size), integer-as-raw(index));
  let remaining-byte-size = byte-size - raw-as-integer(raw-byte-count);
  let (_byte-count :: <raw-integer>, codepoint :: <raw-character>)
    = primitive-decode-valid-utf-8
        (string, primitive-repeated-slot-offset(string),
	 raw-byte-count,
	 integer-as-raw(remaining-byte-size));
  primitive-raw-as-character(codepoint)
end method element-no-bounds-check;

define inline sealed method element-setter
    (new-value :: <character>,
     string :: <byte-string>, index :: <integer>)
 => (character :: <character>)
  if (as(<integer>, new-value) < #x80)
    let byte-size = string.string-representation-size;
    let (raw-byte-count :: <raw-integer>, raw-character-count :: <raw-integer>)
      = primitive-skip-valid-utf-8
          (string, primitive-repeated-slot-offset(string), integer-as-raw(0),
	   integer-as-raw(byte-size), integer-as-raw(index));
    let byte-offset = raw-as-integer(raw-byte-count);
    let remaining-byte-size = byte-size - byte-offset;
    if (index = raw-as-integer(raw-character-count) & remaining-byte-size > 0)
      if (raw-as-integer(string-element(string, byte-offset)) < #x80)
	string-element(string, byte-offset)
	  := primitive-cast-machine-word(<raw-byte>, primitive-character-as-raw(new-value));
	new-value
      else
	error("Only ASCII values may be overwritten by <string> element-setter");
      end if
    else
      element-range-error(string, index)
    end if
  else
    error("Only ASCII values are supported for <string> element-setter");
  end if
end method element-setter;

define inline sealed method element-no-bounds-check-setter
    (new-value :: <character>,
     string :: <byte-string>, index :: <integer>)
 => (character :: <character>)
  element-setter(new-value, string, index)
end method element-no-bounds-check-setter;

define sealed inline method type-for-copy
    (object :: <byte-string>) => (c :: <class>)
  <byte-string>
end method type-for-copy;

define sealed inline method element-type
    (t :: <byte-string>) => (type :: <type>)
  <character>
end method;

define sealed inline method as
    (class == <byte-string>, string :: <byte-string>)
 => (s :: <byte-string>)
  string
end method as;

define method as
    (class == <byte-string>, collection :: <collection>)
 => (s :: <byte-string>);
  let new-string :: <byte-string>
    = make(<byte-string>, size: collection.size);
  replace-subsequence!(new-string, collection);
  new-string
end method as;

define class <byte-string-iteration-state> (<object>)
  slot current-key :: <integer>,
    init-value: 0, init-keyword: current-key:;
  slot current-byte-offset :: <integer>,
    init-value: 0, init-keyword: current-byte-offset:;
end class;

define sealed domain make(singleton(<byte-string-iteration-state>));
define sealed domain initialize(<byte-string-iteration-state>);

define inline function byte-string-next-state
    (string :: <byte-string>, state :: <byte-string-iteration-state>)
 => (state :: <byte-string-iteration-state>)
  let byte-offset = state.current-byte-offset;
  let remaining-byte-size = string.string-representation-size - byte-offset;
  let (byte-count :: <raw-integer>, _codepoint :: <raw-character>)
    = primitive-decode-valid-utf-8
        (string,
	 primitive-repeated-slot-offset(string),
	 integer-as-raw(byte-offset),
	 integer-as-raw(remaining-byte-size));
  state.current-byte-offset := byte-offset + raw-as-integer(byte-count);
  state.current-key := state.current-key + 1;
  state
end function;

define inline function byte-string-previous-state
    (string :: <byte-string>, state :: <byte-string-iteration-state>)
 => (state :: <byte-string-iteration-state>)
  state.current-byte-offset
    := iterate loop (i :: <integer> = state.current-byte-offset - 1)
	 if (i >= 0)
	   let byte = raw-as-integer(string-element(string, i));
	   if (#x80 <= byte & byte < #xC0) // UTF-8 continuation byte
	     loop(i - 1)
	   else
	     i
	   end if
	 else
	   i
	 end
       end iterate;
  state.current-key := state.current-key - 1;
  state
end function;

define inline function byte-string-finished-state?
    (string :: <byte-string>, state :: <byte-string-iteration-state>,
     limit :: <integer>)
 => (finished? :: <boolean>)
  state.current-byte-offset = limit
end function;

define inline function byte-string-current-key
    (sequence :: <byte-string>, state :: <byte-string-iteration-state>)
 => (key :: <integer>)
  state.current-key
end function;

define inline function byte-string-current-element
    (string :: <byte-string>, state :: <byte-string-iteration-state>)
 => (c :: <character>)
  let byte-offset = state.current-byte-offset;
  let remaining-byte-size = string.string-representation-size - byte-offset;
  let (_byte-count :: <raw-integer>, codepoint :: <raw-character>)
    = primitive-decode-valid-utf-8
        (string, primitive-repeated-slot-offset(string),
	 integer-as-raw(byte-offset),
	 integer-as-raw(remaining-byte-size));
  primitive-raw-as-character(codepoint)
end function;

define inline function byte-string-current-element-setter
    (new-value :: <character>, string :: <byte-string>,
     state :: <byte-string-iteration-state>)
 => (new-value :: <character>)
  if (as(<integer>, new-value) < #x80)
    let byte-offset = state.current-byte-offset;
    if (raw-as-integer(string-element(string, byte-offset)) < #x80)
      string-element(string, byte-offset)
	:= primitive-cast-machine-word(<raw-byte>, primitive-character-as-raw(new-value));
      new-value
    else
      error("Only ASCII values may be overwritten by <string> element-setter");
    end if
  else
    error("Only ASCII values are supported for <string> element-setter");
  end if
end function;

define inline function byte-string-copy-state
    (collection :: <byte-string>, state :: <byte-string-iteration-state>)
 => (result :: <byte-string-iteration-state>)
  make(<byte-string-iteration-state>,
       current-key: state.current-key,
       current-byte-offset: state.current-byte-offset)
end function;

define sealed inline method forward-iteration-protocol
    (string :: <byte-string>)
 => (initial-state :: <byte-string-iteration-state>,
     limit :: <integer>,
     next-state :: <function>, finished-state? :: <function>,
     current-key :: <function>,
     current-element :: <function>, current-element-setter :: <function>,
     copy-state :: <function>)
  values(make(<byte-string-iteration-state>),
         string.string-representation-size,
         byte-string-next-state,
         byte-string-finished-state?,
         byte-string-current-key,
         byte-string-current-element,
         byte-string-current-element-setter,
         byte-string-copy-state)
end method forward-iteration-protocol;

define sealed inline method backward-iteration-protocol
    (string :: <byte-string>)
 => (final-state :: <byte-string-iteration-state>,
     limit :: <integer>,
     previous-state :: <function>,
     finished-state? :: <function>,
     current-key :: <function>,
     current-element :: <function>,
     current-element-setter :: <function>,
     copy-state :: <function>)
  let sentinel-state
    = make(<byte-string-iteration-state>,
	   current-key: string.size,
	   current-byte-offset: string.string-representation-size);
  values(byte-string-previous-state(string, sentinel-state),
         -1,
         byte-string-previous-state,
         byte-string-finished-state?,
         byte-string-current-key,
         byte-string-current-element,
         byte-string-current-element-setter,
         byte-string-copy-state)
end method backward-iteration-protocol;

define sealed domain size (<byte-string>);
define sealed domain make (singleton(<byte-string>));
define sealed domain initialize (<byte-string>);

define inline sealed method empty?
    (string :: <byte-string>) => (result :: <boolean>)
  string.size = 0
end method empty?;

define sealed method \<
    (string-1 :: <byte-string>, string-2 :: <byte-string>)
  => (well? :: <boolean>)
  let min-size :: <integer>
    = min(string-1.string-representation-size, string-2.string-representation-size);
  iterate grovel (index :: <integer> = 0)
    if (index >= min-size)
      string-1.string-representation-size < string-2.string-representation-size
    else
      let character-1 = string-element(string-1, index);
      let character-2 = string-element(string-2, index);
      if (primitive-machine-word-equal?(character-1, character-2))
        grovel(index + 1)
      else
        raw-as-integer(character-1) < raw-as-integer(character-2)
      end if
    end if
  end iterate
end method \<;

define sealed method \=
    (string-1 :: <byte-string>, string-2 :: <byte-string>)
 => (eq :: <boolean>)
  unless (string-1.string-representation-size ~= string-2.string-representation-size)
    for (c1 :: <character> in string-1,
         c2 :: <character> in string-2,
         eq = #t then c1 == c2,
         while: eq)
    finally
      eq
    end
  end
end;

define sealed method case-insensitive-equal
    (string-1 :: <byte-string>, string-2 :: <byte-string>)
 => (eq :: <boolean>)
  unless (string-1.string-representation-size ~= string-2.string-representation-size)
    for (c1 :: <character> in string-1,
         c2 :: <character> in string-2,
         eq = #t then c1 == c2 | as-lowercase(c1) == as-lowercase(c2),
         while: eq)
    finally
      eq
    end
  end
end;

define sealed method as-lowercase (string :: <byte-string>)
  => (new-string :: <byte-string>)
  let new-string :: <byte-string>
    = make(<byte-string>, size: string.size);
  for (i :: <integer> from 0 below string.size)
    string-element(new-string, i)
      := primitive-cast-machine-word(<raw-byte>, primitive-character-as-raw(as-lowercase(primitive-raw-as-character(string-element(string, i)))));
  end for;
  new-string
end method as-lowercase;

define sealed method as-uppercase (string :: <byte-string>)
  => (new-string :: <byte-string>)
  let new-string :: <byte-string>
    = make(<byte-string>, size: string.size);
  for (i :: <integer> from 0 below string.size)
    string-element(new-string, i)
      := primitive-cast-machine-word(<raw-byte>, primitive-character-as-raw(as-uppercase(primitive-raw-as-character(string-element(string, i)))));
  end for;
  new-string
end method as-uppercase;

define constant <string-type>
  = type-union(subclass(<string>), <limited-string-type>);

define method limited-string
    (of :: <type>, size :: false-or(<integer>)) => (type :: <string-type>)
  let concrete-class
    = concrete-limited-string-class(of);
  if (size)
    make(<limited-string-type>,
         class:          <string>,
         element-type:   of,
         concrete-class: concrete-class,
         size:           size)
  else
    concrete-class
  end if;
end method;

define sealed method empty
    (class == <byte-string>) => (res :: <byte-string>)
 ""
end method;

define inline method system-allocate-repeated-instance
    (class == <byte-string>, type == <character>, fill,
     repeated-size :: <integer>, repeated-fill :: <character>)
 => (instance :: <byte-string>)
  system-allocate-repeated-byte-instance-terminated
    (<byte-string>, repeated-size, repeated-fill);
end method;

