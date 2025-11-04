/ac {Your divination is complete...}{#IdReset}{IdScript}
/ac {^    +%0 to %1}{/var {tmp}{$1};/var {IdStats}{$IdStats $tmp($0)}{IdScript}}{IdScript}
/ac {^    -%0 to %1}{/var {tmp}{$1};/var {IdStats}{$IdStats $tmp(-$0)}{IdScript}}{IdScript}
/ac {^Object: %0 [%1]}{/var {IdName}{$0}{IdScript}}{IdScript}
/ac {^Equipable Location(s): TAKE %0}{/var {IdLoc}{$0}{IdScript}}{IdScript}
/ac {^Days Left: %0}{/var {IdDays}{@RTrim($0)}{IdScript}}{IdScript}
/ac {^It is surrounded by a faint, green aura.}{/var {IdDays}{$IdDays FNT}{IdScript}}{IdScript}
/ac {^It is surrounded by a bright, green aura.}{/var {IdDays}{$IdDays BRT}{IdScript}}{IdScript}
/ac {^Available Weight: %0 stones}{/var {IdStats}{WGHT($0)}{IdScript}}{IdScript}
/ac {Damage Dice of %0d%1}{/if {@WordCount($1) == 1}{/var {IdDam}{ $0d$1 AVG:@Math(($0*$1+$0)/2)}{IdScript}}{/var tmp @Word($1,1);/var {IdDam}{ $0d$tmp AVG:@Math(($0*$tmp+$0)/2)}{IdScript}}}{IdScript}
/ac {^Damage Dice of %0d%1 and modifies missile damage by %2}{/var {IdDam}{ $0d$1 AVG:@Math(($0*$1+$0)/2)}{IdScript}
/ac {Level Restriction: %0}{/var {IdLevel}{$0}{IdScript}}{IdScript}
/ac {ANTI-EVIL}{/var {IdAtts}{$IdAtts AE}{IdScript}}{IdScript}
/ac {ANTI-NEUTRAL}{/var {IdAtts}{$IdAtts AN}{IdScript}}{IdScript}
/ac {ANTI-GOOD}{/var {IdAtts}{$IdAtts AG}{IdScript}}{IdScript}
/ac {ANTI_CLERIC}{/var {IdAtts}{$IdAtts AC}{IdScript}}{IdScript}
/ac {ANTI_MAGE}{/var {IdAtts}{$IdAtts AM}{IdScript}}{IdScript}
/ac {ANTI_THIEF}{/var {IdAtts}{$IdAtts AT}{IdScript}}{IdScript}
/ac {ANTI_WARRIOR}{/var {IdAtts}{$IdAtts AW}{IdScript}}{IdScript}
/ac {(BACKSTABBER)}{/var {IdAtts}{$IdAtts BS}{IdScript}}{IdScript}
/ac {TWO_HANDED}{/var {IdAtts}{$IdAtts 2H}{IdScript}}{IdScript}
/ac {LONG}{/var {IdAtts}{$IdAtts L}{IdScript}}{IdScript}
/ac {ATTACK}{/var {IdAtts}{$IdAtts ATT}{IdScript}}{IdScript}
/ac {SMITE-EVIL}{/var {IdAtts}{$IdAtts SE}{IdScript}}{IdScript}
/ac {SMITE-GOOD}{/var {IdAtts}{$IdAtts SG}{IdScript}}{IdScript}
/al {#IdReset}{/empty {IdStats};/empty {IdAtts};/empty {IdDam};/empty {IdStats};/empty {IdDays}}{IdScript}
/al {clid}{#IDString cl}{IdScript}
/al {sid}{#IDString say}{IdScript}
/al {tid}{#IDString town}{IdScript}
/al {chid}{#IDString /chata}{IdScript}
/al {#IDString %0}{$0 $IdName (@RTrim(@LTrim($IdLoc))) LV:$IdLevel [@RTrim(@LTrim($IdAtts))] Days:$IdDays$IdDam @LTrim($IdStats)}{IdScript}
