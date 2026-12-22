# state of a coset table: closed?, number of cosets defined, number of cosets
# deleted, pending coincidences
gap> state := s -> [ s!.firstDef = 0, s!.ndefs, s!.nrdel, s!.coincs ];;

# first example in the manual: a presentation by Cavicchioli
gap> F := FreeGroup( "a", "b" );;  a := F.1;;  b := F.2;;
gap> G := F / [ a^-2*b*a*b^-1*a*b, a^3*b^-1*a^-2*b^-1 ];;
gap> H := Subgroup( G, [ G.1 ] );;
gap> sheet := InteractiveTC( G, H );;
gap> state( sheet );
[ false, 1, 0, [  ] ]

# the Felsch strategy leads to 12 cosets without coincidences
gap> ItcCloseTableFelsch( sheet, 0, 0 );
gap> state( sheet );
[ true, 12, 0, [  ] ]
gap> Index( G, H );
12

# and so do the three gaps strategies
gap> menu := First( sheet!.menus, m -> m!.title = "Close" );;
gap> for i in [ 2 .. 4 ] do
>      ItcClear( sheet, 0, 0 );
>      ItcCloseTableGaps( sheet, menu, menu!.entries[i] );
>      Print( state( sheet ), "\n" );
>    od;
[ true, 12, 0, [  ] ]
[ true, 12, 0, [  ] ]
[ true, 12, 0, [  ] ]

# HLT needs 13 definitions, and has one coincidence
gap> ItcClear( sheet, 0, 0 );
gap> ItcCloseTableHLT( sheet, 0, 0 );
gap> state( sheet );
[ true, 13, 1, [  ] ]

#
gap> ItcQuit( sheet, 0, 0 );
gap> IsAlive( sheet );
false

# the examples can be opened
gap> for name in [ "cav", "e1", "f27", "g8723" ] do ItcExample( name ); od;
