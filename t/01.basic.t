use strict;
use Test::More tests => 11;
use re::engine::RE2;

ok("Hello, world" !~ /Goodbye, world/);
is($1, undef);

ok("Hello, world" =~ /Hello, (world)/);
is($1, 'world');

# Captures are kept when the string is modified in place. The strings are built
# with .= because a constant shares its buffer, which hides the fault.
{
  my $s = "abc";
  $s .= "abc";
  $s =~ /(b)(c)/;
  $s =~ tr/a-c/A-C/;
  is("$1$2", 'bc', 'captures after tr');
  is($&, 'bc', '$& after tr');

  $s = "abc";
  $s .= "abc";
  $s =~ /(b)/;
  substr($s, 0, 3, "xyz");
  is($1, 'b', 'capture after substr');

  $s = "one two";
  (my $t = $s) =~ s/(\w+)/<$1>/g;
  is($t, '<one> <two>', 'capture in s///g');
}

is qr/(Hello), (world)/->number_of_capture_groups, 2;

no re::engine::RE2;
is(eval '"Hello, world" =~ /^(?!Hello).*, (world)/', '');

if (fork) {
    ok(1);
} 

