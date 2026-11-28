-- What's new window: after an update it lists the changes since the last seen version.
-- /hht news opens it any time with the full history below.
local ADDON, HHT = ...
local UI = HHT.UI

HHT:AddGerman({
    ["What's new"] = "Was ist neu",
    ["Version %s"] = "Version %s",
    ["Show this window after updates"] = "Dieses Fenster nach Updates zeigen",
    ["Close"] = "Schließen",
    ["No notes for this version."] = "Keine Hinweise zu dieser Version.",
    ["Show what's new after an update"] = "Nach einem Update zeigen, was neu ist",
})

-- Release notes, newest first. Keys: v = version, en / de = one line per change.
local NOTES = {
    {
        v = "1.8.1",
        en = {
            "Cooldowns: fixed the blocked-action error some players got when getting hit in combat. The icons now stay visible and change in combat as they should.",
            "Cooldowns: an icon that appears in combat shows up at the end of the row instead of at an old, far-away spot.",
        },
        de = {
            "Cooldowns: Der Blockierte-Aktion-Fehler, den manche beim Getroffenwerden im Kampf hatten, ist behoben. Die Symbole bleiben im Kampf sichtbar und wechseln wie vorgesehen.",
            "Cooldowns: Ein Symbol, das im Kampf erscheint, taucht am Ende der Reihe auf statt an einem alten, weit entfernten Platz.",
        },
    },
    {
        v = "1.8.0",
        en = {
            "New module Pet Claw: a button that shows when your pet has enough focus for Claw. It dims or hides below the limit you set, shows the global cooldown and your key, and an optional ring around it fills with the focus of your pet. It is part of the quick install.",
            "Pet Claw easy mode: pick up to 10 attacks, for example Arcane Shot. Their keys then also fire Claw, so it no longer eats the focus your pet needs for Growl. Off by default.",
            "Pet database: new abilities (Sonic Blast, Mine!, Pinch, Savage Rend, Tendon Rip, Web) and ranks, 32 more beasts, more teaching beasts, the speed of 631 beasts, and Trickster's Dance fixed. Leftovers of other game versions (Fire Breath, Poison Spit, Warp, Gore) are gone, and Screech and Dash now match the beasts of Forever.",
            "Map: clicking the same beast or the 'All on map' button again takes the pins off the map.",
            "Pet release: the Release entry in the pet menu opens its own confirmation window with a note that it cannot be undone. This also avoids the blocked-action error some players got afterwards.",
            "Pet status no longer overrides the fading of UI addons like ForeverImmersion.",
            "The extra reagent bag of Forever is now searched too, so pet food and ammo in it are found by the Pet feeder and the ammo tools.",
        },
        de = {
            "Neues Modul Begleiter-Klaue: ein Knopf, der zeigt, wann dein Begleiter genug Fokus für Klaue hat. Unter der eingestellten Grenze wird er abgedunkelt oder ausgeblendet, zeigt den globalen Cooldown und deine Taste, und ein optionaler Ring um ihn füllt sich mit dem Fokus deines Begleiters. Teil der Schnellinstallation.",
            "Begleiter-Klaue Easy-Modus: Wähle bis zu 10 Angriffe, zum Beispiel Arkaner Schuss. Ihre Tasten lösen dann auch Klaue aus, sodass sie nicht mehr den Fokus frisst, den dein Begleiter für Knurren braucht. Standardmäßig aus.",
            "Tierdatenbank: neue Fähigkeiten (Schallstoß, Meins!, Kneifen, Wildes Zerfleischen, Sehnenriss, Netz) und Ränge, 32 weitere Tiere, mehr lehrende Tiere, das Tempo von 631 Tieren und ein behobener Fehler bei Gaunertanz. Überbleibsel anderer Spielversionen (Feueratem, Giftspucke, Warp, Aufspießen) sind entfernt, und Kreischen und Sprinten passen jetzt zu den Tieren von Forever.",
            "Karte: Ein erneuter Klick auf dasselbe Tier oder den Knopf 'Alle auf Karte' nimmt die Punkte wieder von der Karte.",
            "Begleiter entlassen: Der Eintrag im Begleiter-Menü öffnet ein eigenes Bestätigungsfenster mit dem Hinweis, dass es nicht rückgängig zu machen ist. Das vermeidet auch den Blockierte-Aktion-Fehler, den manche danach hatten.",
            "Der Tierstatus überschreibt nicht mehr das Ausblenden von UI-Addons wie ForeverImmersion.",
            "Die zusätzliche Reagenzientasche von Forever wird jetzt ebenfalls durchsucht, sodass Begleiter-Futter und Munition darin vom Tier füttern und den Munitions-Werkzeugen gefunden werden.",
        },
    },
    {
        v = "1.7.4",
        en = {
            "A note from me: I currently have a lot of real-life work, so there were few updates lately. I will try to invest more time again as soon as I can. Thank you for your patience!",
            "Pet stance: fixed the button doing nothing after the latest client patch. The patch removed the stances from the pet bar, so Defensive and Passive could not be triggered any more. The addon now takes over the actions it placed earlier and keeps them.",
            "Pet training hint: the tooltip no longer shows '0 points' when the cost is unknown, and the popup only appears when your pet can really pay for the rank. The trainer costs are now built in, and the column 'Next rank' in the Pet dex shows the difference to pay.",
            "Rare beast alert: the small 'possible' hint is compact again and no longer as wide as the full alert. Its position now matches the place you dragged the big window to.",
            "Pet feeder: it no longer scans your bags or learns food in combat, which could block placing items.",
            "Fixed blocked-action errors when settings previews of modules were shown in combat.",
        },
        de = {
            "Eine Anmerkung von mir: Ich habe gerade viel im echten Leben zu tun, deswegen gab es zuletzt nur wenige Updates. Ich versuche, sobald es geht wieder mehr Zeit zu investieren. Danke für eure Geduld!",
            "Begleiter-Haltung: Der Button tat nach dem letzten Client-Patch nichts mehr. Der Patch hat die Haltungen aus der Begleiterleiste entfernt, dadurch ließen sich Defensiv und Passiv nicht mehr auslösen. Das Addon übernimmt jetzt die Aktionen, die es früher platziert hat, und behält sie.",
            "Begleiter-Training-Hinweis: Der Tooltip zeigt nicht mehr '0 Punkte', wenn der Preis unbekannt ist, und das Popup erscheint nur noch, wenn dein Begleiter den Rang wirklich bezahlen kann. Die Trainerpreise sind jetzt fest eingebaut, und die Spalte 'Nächster Rang' im Begleiter-Lexikon zeigt die Differenz, die du zahlst.",
            "Seltenes-Tier-Hinweis: Der kleine 'möglich'-Hinweis ist wieder kompakt und nicht mehr so breit wie die volle Warnung. Seine Position passt jetzt zu der Stelle, an die du das große Fenster gezogen hast.",
            "Begleiter-Futter: Es scannt keine Taschen und lernt kein Futter mehr im Kampf, was das Platzieren von Gegenständen blockieren konnte.",
            "Blockierte-Aktion-Fehler behoben, wenn Einstellungs-Vorschauen von Modulen im Kampf gezeigt wurden.",
        },
    },
    {
        v = "1.7.3",
        en = {
            "Pet training hint: fixed a missing hint for ranks your pet could afford. Beast Training only charges the difference to the rank the pet already has (for example 4 points for Bite rank 7 over rank 6), the hint wrongly counted the full price.",
            "Warnings: the Hunter's Mark warning can now be limited to 'All targets', 'Elites and bosses' or 'Bosses only', the same as the target debuffs.",
            "Cooldowns: with 'Show when' set to 'Combat or target', the icons now also appear when you pull without a target. They kept hidden because they never got a place on the bar.",
        },
        de = {
            "Begleiter-Training-Hinweis: Ein fehlender Hinweis für Ränge, die dein Begleiter bezahlen konnte, ist behoben. Das Tiertraining berechnet nur die Differenz zum Rang, den der Begleiter schon hat (zum Beispiel 4 Punkte für Biss Rang 7 über Rang 6), der Hinweis hat fälschlich den vollen Preis gezählt.",
            "Warnungen: Die Jägermarkierung-Warnung lässt sich jetzt auf 'Alle Ziele', 'Elite und Bosse' oder 'Nur Bosse' beschränken, genau wie bei den Ziel-Debuffs.",
            "Abklingzeiten: Mit 'Anzeigen wenn' auf 'Kampf oder Ziel' erscheinen die Symbole jetzt auch, wenn du ohne Ziel pullst. Sie blieben versteckt, weil sie nie einen Platz in der Leiste bekamen.",
        },
    },
    {
        v = "1.7.2",
        en = {
            "New option 'Mute all sounds (all modules)' in the general settings. It silences every alert sound of the addon at once. Each module still has its own sound option for single sounds.",
            "The Procs sound is now off by default for new installs. Existing settings are not changed.",
        },
        de = {
            "Neue Option 'Alle Töne stummschalten (alle Module)' in den allgemeinen Einstellungen. Sie schaltet alle Warntöne des Addons auf einmal stumm. Jedes Modul hat weiterhin seine eigene Ton-Option für einzelne Töne.",
            "Der Procs-Ton ist bei neuen Installationen jetzt standardmäßig aus. Bestehende Einstellungen bleiben unverändert.",
        },
    },
    {
        v = "1.7.1",
        en = {
            "Pet status: new options 'Show portrait' and 'Portrait border' (page Content). Without the portrait the bars move to the left, and the level and upgrade arrow are hidden. The options apply to the addon's own frame, not when it is attached to the default pet frame.",
            "Profiles: the characters of your account are now recognised by their name only. The game client reported an empty realm name after the latest patch, which listed every character twice in the 'take over settings' list. Old entries are cleaned up by themselves.",
        },
        de = {
            "Begleiter-Status: Neue Optionen 'Porträt zeigen' und 'Porträt-Rand' (Seite Inhalt). Ohne Porträt rücken die Balken nach links, Level und Upgrade-Pfeil entfallen. Die Optionen gelten für das eigene Frame des Addons, nicht wenn es am Standard-Begleiterrahmen angeheftet ist.",
            "Profile: Die Charaktere deines Accounts werden jetzt nur noch am Namen erkannt. Der Spielclient meldete nach dem letzten Patch einen leeren Realm-Namen, wodurch jeder Charakter in der Liste 'Einstellungen übernehmen' doppelt auftauchte. Alte Einträge werden von selbst aufgeräumt.",
        },
    },
    {
        v = "1.7.0",
        en = {
            "New module Pet stance: one button and key that switches your pet between Aggressive, Defensive, Assist and Passive, also in combat. Pick a main stance and a second one to toggle with, and give Shift, Ctrl and Alt their own stances on the same key. A right-click on the icon lists the four stances. The icon shows the active stance, your key, or the key of the pet bar button. It is on by default and part of the quick install (page 'Aspect, tracking and pet stance').",
            "Pet stance: the game's own commands for Aggressive and Defensive do nothing in this client, so stances that are not on the pet bar are placed once on an unused action slot (115-120). The advanced settings let you choose the slot yourself. A slot in use is never replaced, and if something else is put on a slot the addon placed, it leaves it alone and picks another.",
            "Warnings: new option 'Warn when ammo is low' (off by default) shows a Low ammo warning icon when the ammo of your weapon drops below the limit set in the Ammo module.",
            "Summons: new option 'Hide the default summon timers' (on by default) hides the game's own summon icons under the player frame, like the cast bar option does.",
            "The addon now sorts under 'Hunter' in the AddOns list.",
        },
        de = {
            "Neues Modul Begleiter-Haltung: ein Knopf und eine Taste, die deinen Begleiter zwischen Aggressiv, Defensiv, Assistieren und Passiv wechseln, auch im Kampf. Wähle eine Haupthaltung und eine zweite zum Umschalten und gib Shift, Strg und Alt eigene Haltungen auf derselben Taste. Ein Rechtsklick auf das Symbol listet die vier Haltungen. Das Symbol zeigt die aktive Haltung, deine Taste oder die Taste des Knopfs auf der Begleiter-Leiste. Es ist standardmäßig an und Teil der Schnellinstallation (Seite 'Aspekt, Aufspüren und Begleiter-Haltung').",
            "Begleiter-Haltung: Die Befehle des Spiels für Aggressiv und Defensiv tun in diesem Client nichts. Haltungen, die nicht auf der Begleiter-Leiste liegen, werden deshalb einmalig auf einen unbenutzten Aktionsslot (115-120) gelegt. In den erweiterten Einstellungen kannst du den Slot selbst wählen. Ein belegter Slot wird nie ersetzt, und wenn etwas anderes auf einen vom Addon gesetzten Slot gelegt wird, lässt das Addon ihn in Ruhe und wählt einen anderen.",
            "Warnungen: Neue Option 'Warnen wenn die Munition knapp wird' (standardmäßig aus) zeigt ein Symbol 'Wenig Munition', wenn die Munition deiner Waffe unter die im Munitions-Modul gesetzte Grenze fällt.",
            "Beschwörungen: Neue Option 'Standard-Beschwörungsanzeige ausblenden' (standardmäßig an) blendet die Beschwörungs-Symbole des Spiels unter dem Spielerrahmen aus, wie bei der Zauberleiste.",
            "Das Addon wird in der Addon-Liste jetzt unter 'Jäger' einsortiert.",
        },
    },
    {
        v = "1.6.1",
        en = {
            "New bug report: /hht report (or Settings, Bug report) opens a window with a compact, postable line holding your settings and debug info, ready to copy into a bug report.",
            "Pet feeder: the menu no longer says 'Nothing to choose from' when your pet's food is missing from the list. Shift+click the feeder icon to scan your bags once: the addon opens them, casts Feed Pet and learns which food your pet eats. It also learns when you click Feed Pet yourself, and works with bag addons. Press Esc afterwards to drop the Feed Pet cursor.",
            "Pet feeder: added Sickly Looking Fish and Galestrider Jerky, and a fallback diet by pet family when the game does not report one.",
            "Beast watch: the alert now starts as a small hint and a click on it opens the full window (another click folds it back). The close button closes it completely.",
            "Beast watch: the title says 'Possible ... beast' until you really see the beast, then 'Rare beast found' / 'Wishlist beast found' with a soft flash of the frame. Only the small 'possible' hint closes by itself, a found beast stays until you close it.",
            "Beast watch: the sound only plays when a beast is found. Wishlist beasts get a green frame.",
            "Beast watch: new option 'Show 'possible' hints near a known spawn' (off by default). Off means the alert only appears when you really see the beast.",
            "Pet training hint: ranks your pet cannot pay for with its free training points are no longer offered. The costs of the pet trainer abilities are read from Beast Training the first time you open it.",
            "Pet training hint: a tooltip on each row shows the spell, the needed pet level and training points, and your free points. The hint checks again when your points or your pet's loyalty change.",
            "New test commands: /hht trainpoints [number|off], /hht feedforget and /hht feedprobe.",
        },
        de = {
            "Neuer Fehlerbericht: /hht report (oder Einstellungen, Fehlerbericht) öffnet ein Fenster mit einer kompakten, postbaren Zeile mit deinen Einstellungen und Debug-Infos, bereit zum Kopieren in einen Fehlerbericht.",
            "Tier füttern: Das Menü sagt nicht mehr 'Nothing to choose from', wenn das Futter deines Tiers in der Liste fehlt. Shift+Klick aufs Futter-Symbol scannt einmal deine Taschen: Das Addon öffnet sie, wirkt Tier füttern und lernt, was dein Tier frisst. Es lernt auch, wenn du selbst auf Tier füttern klickst, und funktioniert mit Taschen-Addons. Drücke danach Esc, um den Futter-Cursor zu beenden.",
            "Tier füttern: Sickly Looking Fish und Galestrider Jerky ergänzt, dazu eine Ersatz-Nahrung nach Tierfamilie, wenn das Spiel keine meldet.",
            "Tierbeobachtung: Der Hinweis startet jetzt als kleines Fenster, ein Klick öffnet das volle Fenster (ein weiterer Klick klappt es wieder ein). Der Schließen-Knopf schließt alles.",
            "Tierbeobachtung: Der Titel lautet 'Mögliches ... Tier', bis du das Tier wirklich siehst, dann 'Seltenes Tier gefunden' / 'Wunschlisten-Tier gefunden' mit einem weichen Aufleuchten des Rahmens. Nur der kleine 'möglich'-Hinweis schließt sich selbst, ein gefundenes Tier bleibt, bis du es schließt.",
            "Tierbeobachtung: Der Ton kommt nur, wenn ein Tier gefunden wird. Wunschlisten-Tiere haben einen grünen Rahmen.",
            "Tierbeobachtung: Neue Option '\"Möglich\"-Hinweis nahe bekannter Spawnpunkte' (standardmäßig aus). Aus heißt, der Hinweis erscheint erst, wenn du das Tier wirklich siehst.",
            "Begleiter-Training-Hinweis: Ränge, die dein Tier mit seinen freien Trainingspunkten nicht bezahlen kann, werden nicht mehr angeboten. Die Kosten der Tiertrainer-Fähigkeiten werden beim ersten Öffnen des Tiertrainings gelesen.",
            "Begleiter-Training-Hinweis: Ein Tooltip an jeder Zeile zeigt den Zauber, das nötige Begleiter-Level und die Trainingspunkte sowie deine freien Punkte. Der Hinweis prüft neu, wenn sich Punkte oder Loyalität des Tiers ändern.",
            "Neue Testbefehle: /hht trainpoints [Zahl|off], /hht feedforget und /hht feedprobe.",
        },
    },
    {
        v = "1.6.0",
        en = {
            "New module Easy tame: with no pet and a tameable beast in range, a click-icon appears. The first click lays your Freezing Trap, the second casts Tame Beast, in combat too. If you cancel the tame, the trap step comes back. It skips steps you cannot do yet (no trap or no Tame Beast learned), stays hidden while you have a pet in the active slot or all 3 pets, shows the trap cooldown and your action bar key, and can have its own key. It is on by default and part of the quick install.",
            "Warnings: new Advanced options for the missing pet warning, both on by default: 'Not with Lone Wolf' and 'Not without a callable pet' (needs Pet Dex).",
            "Warnings: the missing pet warning now also appears right after you take your pet out of the stable, before you call it for the first time.",
            "Warnings: the warning sound plays once per new warning and stays quiet for 30 seconds for the same one, so a flickering warning no longer beeps on every shot.",
            "Swing timer: new option 'Hide the default swing timer' (on by default) hides the game's own swing timer, like the cast bar option does. Your original setting comes back when you switch it off.",
            "Distance: segments can now run left to right, right to left, bottom to top or top to bottom ('Direction'), and there are two new layouts, 'Arc (narrow)' and 'Arc (wide)'.",
            "Aspects and tracking: the toggle key now starts with the primary spell whenever no aspect is active, for example after dismounting. The settings no longer trigger a blocked-action error when combat starts.",
            "Ammo vendors: the Restock ammo button keeps a minimum gap to its neighbour icons.",
            "The label 'Snap frames to each other while moving' is shorter.",
        },
        de = {
            "Neues Modul Easy tame: Ohne Begleiter und mit einem zähmbaren Tier in Reichweite erscheint ein Klick-Symbol. Der erste Klick legt deine Eisfalle, der zweite wirkt Wildtier zähmen, auch im Kampf. Brichst du das Zähmen ab, kommt wieder der Fallen-Schritt. Schritte, die du noch nicht kannst (keine Falle oder kein Wildtier zähmen gelernt), werden übersprungen. Es bleibt verborgen, solange im aktiven Slot ein Begleiter steht oder du alle 3 Begleiter hast. Es zeigt die Fallen-Abklingzeit und deine Aktionsleisten-Taste und kann eine eigene Taste haben. Es ist standardmäßig an und Teil der Schnellinstallation.",
            "Warnungen: Zwei neue Erweitert-Optionen für die Warnung bei fehlendem Tier, beide standardmäßig an: 'Nicht mit Einzelgänger' und 'Nicht ohne rufbaren Begleiter' (braucht die Tierdatenbank).",
            "Warnungen: Die Warnung bei fehlendem Tier erscheint jetzt auch direkt, nachdem du dein Tier aus dem Stall geholt hast, noch bevor du es zum ersten Mal rufst.",
            "Warnungen: Der Warnton kommt einmal pro neuer Warnung und schweigt für dieselbe 30 Sekunden lang, damit eine flackernde Warnung nicht bei jedem Schuss piept.",
            "Swing-Timer: Die neue Option 'Standard-Schwung-Timer ausblenden' (standardmäßig an) blendet den Schwung-Timer des Spiels aus, wie bei der Zauberleiste. Dein ursprünglicher Wert kommt zurück, wenn du sie ausschaltest.",
            "Distanz: Die Segmente laufen jetzt wahlweise von links nach rechts, rechts nach links, unten nach oben oder oben nach unten ('Richtung'), dazu gibt es zwei neue Layouts, 'Bogen (schmal)' und 'Bogen (breit)'.",
            "Aspekt und Aufspüren: Die Umschalt-Taste beginnt jetzt immer mit dem Hauptzauber, wenn kein Aspekt aktiv ist, zum Beispiel nach dem Absteigen. Die Einstellungen lösen beim Kampfbeginn keinen Blockiert-Fehler mehr aus.",
            "Munitionshändler: Der Knopf 'Munition auffüllen' hält einen Mindestabstand zu den Nachbarsymbolen.",
            "Die Beschriftung 'Frames beim Verschieben aneinander einrasten' ist kürzer.",
        },
    },
    {
        v = "1.5.4",
        en = {
            "Cast bar: it now stays on top of other windows (for example the profession window). The new Advanced option 'Move cast bar to back' puts it behind them again.",
            "Cast bar: when you craft several items at once, the bar covers the whole batch and only fills once the last one is done. The name shows the count, e.g. (3/10), and the time shows the total time left in brackets.",
            "Summons: the timer swipe now runs the other way round: the remaining time stays bright and the elapsed part greys out.",
        },
        de = {
            "Zauberleiste: Sie bleibt jetzt über anderen Fenstern (zum Beispiel dem Berufefenster). Die neue Erweitert-Option 'Zauberleiste nach hinten legen' schiebt sie wieder dahinter.",
            "Zauberleiste: Stellst du mehrere Gegenstände auf einmal her, zeigt die Leiste den ganzen Stapel und füllt sich erst, wenn der letzte fertig ist. Der Name zeigt den Zähler, z. B. (3/10), und die Zeit die Gesamtrestzeit in Klammern.",
            "Beschwörungen: Der Timer-Kreis läuft jetzt andersherum: Die Restzeit bleibt hell, der abgelaufene Teil wird grau.",
        },
    },
    {
        v = "1.5.3",
        en = {
            "Restock ammo now also works with BetterBags' vendor window: the button sits at the bottom left of its Buy tab.",
            "Restock ammo: with only one vendor button (e.g. only Sell Junk) the row is now laid out so the new button no longer sits against the buyback slot.",
            "Restock ammo: the button now hides when you switch to the Buyback tab.",
        },
        de = {
            "Munition auffüllen funktioniert jetzt auch mit dem Händlerfenster von BetterBags: Der Knopf sitzt unten links im Kaufen-Tab.",
            "Munition auffüllen: Hat der Händler nur einen eigenen Knopf (z. B. nur 'Müll verkaufen'), wird die Reihe jetzt so angeordnet, dass der neue Knopf nicht mehr am Rückkauf-Slot klebt.",
            "Munition auffüllen: Der Knopf verschwindet jetzt, wenn du auf den Rückkauf-Tab wechselst.",
        },
    },
    {
        v = "1.5.2",
        en = {
            "Ammo vendors: a new Restock ammo icon appears in the vendor window's button row. One click fills your quiver or ammo pouch with the ammo your weapon uses (the equipped kind, otherwise the best the vendor sells). The tooltip shows amount and price, and a prompt asks before buying. Position, spacing and the shifting of the vendor's own buttons can be set under Ammo vendors > Vendor window (Advanced).",
            "Low ammo or low pet food: the matching vendors are now shown on the map automatically while the warning is active, and hidden again when it is fixed. If they were already on, they stay on.",
            "Threat: the old checkbox is now a choice, 'Show bar': always, in a group or with a pet, or only in a group (the pet does not count).",
            "Target debuffs: the border colour is replaced by two colours, 'Active border' (green by default) and 'Missing debuff'. The border glow now works on the debuff icons too.",
            "Target debuffs: the missing icon no longer flashes briefly when you change target or click through the settings.",
            "Proc icons now sit behind the other modules.",
            "Cast bar: the game's 'Opening - No Text' (quest items, chests) now reads 'Looting'.",
        },
        de = {
            "Munitionshändler: Im Händlerfenster gibt es in der Knopfreihe ein neues Symbol 'Munition auffüllen'. Ein Klick füllt Köcher oder Munitionsbeutel mit der Munition, die deine Waffe nutzt (die angelegte Sorte, sonst die beste des Händlers). Der Tooltip zeigt Menge und Preis, und vor dem Kauf fragt ein Fenster nach. Position, Abstand und das Verschieben der Händlerknöpfe stellst du unter Ammo vendors > Händlerfenster ein (Erweitert).",
            "Wenig Munition oder wenig Tierfutter: Die passenden Händler erscheinen jetzt automatisch auf der Karte, solange die Warnung aktiv ist, und verschwinden wieder, sobald sie behoben ist. Waren sie schon eingeschaltet, bleiben sie an.",
            "Bedrohung: Aus der alten Checkbox wurde eine Auswahl 'Anzeige': immer, in Gruppe oder mit Pet, oder nur in Gruppe (das Pet zählt nicht).",
            "Ziel-Debuffs: Die Rahmenfarbe wurde durch zwei Farben ersetzt, 'Aktiver Rahmen' (standardmäßig grün) und 'Debuff fehlt'. Das Rahmen-Glühen funktioniert jetzt auch bei den Debuff-Symbolen.",
            "Ziel-Debuffs: Das Symbol für einen fehlenden Debuff blitzt nicht mehr kurz auf, wenn du das Ziel wechselst oder durch die Einstellungen klickst.",
            "Die Proc-Symbole liegen jetzt hinter den anderen Modulen.",
            "Zauberleiste: Das Spiel-interne 'Opening - No Text' (Questgegenstände, Truhen) heißt jetzt 'Looten'.",
        },
    },
    {
        v = "1.5.1",
        en = {
            "Pet feeder: buff food (for example Tasty Lion Steak) is now reliably recognised and left alone by the automatic pick, even when its tooltip was not fully loaded the first time.",
            "Pet feeder: the low food warning is now also tracked while the settings page is open, so the count turns red as soon as it is below your limit. The Warnings preview shows the 'Low pet food' icon.",
        },
        de = {
            "Begleiter füttern: Buff-Futter (zum Beispiel Tasty Lion Steak) wird jetzt zuverlässig erkannt und von der automatischen Wahl in Ruhe gelassen, auch wenn der Tooltip beim ersten Mal noch nicht ganz geladen war.",
            "Begleiter füttern: Die Warnung bei wenig Futter wird jetzt auch bei geöffneter Einstellungsseite erfasst, die Zahl wird also rot, sobald sie unter deinem Grenzwert liegt. Die Vorschau der Warnungen zeigt das Symbol 'Wenig Futter'.",
        },
    },
    {
        v = "1.5.0",
        en = {
            "Quick install (the in-game installer) now shows the same rows as the settings, so what you set there is what you get later. Modules on one page are separated by a coloured header, and the window can be made taller or shorter by dragging its bottom edge. /hht setup starts it any time.",
            "Settings: every module page was rebuilt. Rows are grouped, and each section has a Simple and an Advanced view, so you only see what you need.",
            "One look for everything: icon shape (round or square), border thickness and colour, border glow and its strength, bar texture and rounded bars are set once, in the general settings or in the quick install, with an animated preview. Every module page can still change its own.",
            "Border glow: a soft glow in the border colour around icons and bars. Rounded bars get a matching pill-shaped glow, and the cast bar flash glows with it. Menu icons, list icons and the icons of the pet popups stay plain.",
            "Cast bar: choose the icon shape, and the space between icon and bar (Advanced).",
            "Show when and Opacity sit in the same place on every module page.",
            "Pet popups: new header with the pet icon, and the pet training hint shows the Beast Training icon.",
            "Map layers always show only your own faction, the 'Only my faction' switch is gone.",
            "Scaling no longer pushes frames out of place, and borders stay sharp at every UI scale.",
            "Fixed: the border glow now appears on the cooldowns, aspect and tracking keys and summons as soon as you switch it on. The macro page of the quick install is tidy again.",
        },
        de = {
            "Die Schnell-Einrichtung (der Ingame-Installer) zeigt jetzt dieselben Zeilen wie die Einstellungen, was du dort einstellst, bekommst du später genauso. Module auf einer Seite sind durch eine farbige Kopfzeile getrennt, und die Fensterhöhe lässt sich am unteren Rand ziehen. /hht setup startet sie jederzeit.",
            "Einstellungen: Jede Modulseite wurde neu aufgebaut. Die Zeilen sind gruppiert, und jeder Abschnitt hat eine Einfach- und eine Erweitert-Ansicht, damit du nur siehst, was du brauchst.",
            "Ein Look für alles: Symbolform (rund oder eckig), Rahmenstärke und -farbe, Rahmen-Glühen mit Stärke, Leistentextur und abgerundete Leisten stellst du einmal ein, in den allgemeinen Einstellungen oder in der Schnell-Einrichtung, mit animierter Vorschau. Jede Modulseite kann es weiterhin einzeln ändern.",
            "Rahmen-Glühen: ein weicher Schein in der Rahmenfarbe um Symbole und Leisten. Abgerundete Leisten bekommen einen passenden pillenförmigen Schein, und beim Aufblitzen der Zauberleiste glüht er mit. Menü-Symbole, Listen-Symbole und die Symbole der Tier-Popups bleiben schlicht.",
            "Zauberleiste: Du kannst die Symbolform und den Abstand zwischen Symbol und Leiste wählen (Erweitert).",
            "Anzeigen wenn und Deckkraft stehen auf jeder Modulseite am selben Platz.",
            "Tier-Popups: neue Kopfzeile mit dem Tier-Symbol, und der Tierausbildungs-Hinweis zeigt das Symbol der Tierausbildung.",
            "Kartenebenen zeigen immer nur deine eigene Fraktion, der Schalter 'Nur meine Fraktion' entfällt.",
            "Beim Skalieren rutschen Fenster nicht mehr weg, und Rahmen bleiben bei jeder UI-Skalierung scharf.",
            "Behoben: Das Rahmen-Glühen erscheint jetzt auch bei den Abklingzeiten, den Aspekt- und Aufspür-Tasten und den Beschwörungen, sobald du es einschaltest. Die Makro-Seite der Schnell-Einrichtung ist wieder ordentlich.",
        },
    },
    {
        v = "1.4.3",
        en = {
            "Rare pet arrow: click it to target the beast. A macro 'HHT Beast' is created and updated for you (it is not placed on any bar), and the chat tells you when it was updated. Clicking a spawn point on the world map now also sets the arrow.",
            "Pet bar: right-click the portrait or the health bar for the pet menu (Rename, Dismiss, Release) when the default pet frame is hidden.",
            "Pet upgrades in this zone: abilities you can already train in Beast Training (for example Dash) are no longer listed.",
            "Beast alert: the 'Family learns' column is no longer cut off.",
            "Fixed 'Interface action failed because of an AddOn' errors from the arrow and from the food window after taming.",
        },
        de = {
            "Seltenen-Pfeil: Ein Klick darauf visiert das Tier an. Das Makro 'HHT Beast' wird automatisch angelegt und aktualisiert (es liegt auf keiner Leiste), und der Chat meldet, wann es aktualisiert wurde. Ein Klick auf einen Spawn-Punkt der Weltkarte setzt jetzt auch den Pfeil.",
            "Tierleiste: Rechtsklick auf Porträt oder Lebensbalken öffnet das Begleiter-Menü (Umbenennen, Wegschicken, Freilassen), wenn das Standard-Begleiterfenster ausgeblendet ist.",
            "Begleiter-Upgrades in dieser Zone: Fähigkeiten, die du in der Tierausbildung schon trainieren kannst (z. B. Spurt), werden nicht mehr aufgelistet.",
            "Tier-Hinweis: Die Spalte 'Familie lernt' ist nicht mehr abgeschnitten.",
            "Fehler 'Interface-Aktion wegen eines AddOns fehlgeschlagen' beim Pfeil und beim Futter-Fenster nach dem Zähmen behoben.",
        },
    },
    {
        v = "1.4.2",
        en = {
            "Cast bar: the default Blizzard cast bar is hidden by default while the HunterTools cast bar is active, including the red 'Interrupted' bar. It can be switched back in the cast bar settings and in the quick install.",
            "Pet bar: the default Blizzard pet frame can be hidden (on by default), or the pet bar can be attached to it. Attached, you keep the Blizzard portrait, health, focus and happiness, and the HunterTools rows (experience, loyalty, abilities) sit underneath, with the level and the upgrade arrow drawn over the portrait and Frenzy to its left. Both options are in the pet settings and the quick install.",
            "Proc overlay: each proc can be shown as an icon instead of the art, with timer, stack count, size and shape. Drag the icons where you want them while the frames are unlocked.",
            "Proc overlay: all proc graphics were rendered at a higher resolution with smoother edges, so they look sharper on 2K and 4K monitors.",
            "Frenzy proc: now sits above the others and fades from right to left by default.",
            "Unlock frames: a cog next to the switch lets you choose which modules can be moved (all by default).",
        },
        de = {
            "Zauberleiste: Die Standard-Zauberleiste von Blizzard ist standardmäßig ausgeblendet, solange die HunterTools-Zauberleiste aktiv ist, auch die rote 'Unterbrochen'-Leiste. In den Einstellungen der Zauberleiste und in der Schnell-Einrichtung lässt sich das wieder ändern.",
            "Tierleiste: Das Standard-Begleiterfenster von Blizzard lässt sich ausblenden (standardmäßig an), oder die Tierleiste wird daran angeheftet. Angeheftet bleiben Porträt, Leben, Fokus und Zufriedenheit von Blizzard, und die HunterTools-Zeilen (Erfahrung, Loyalität, Fähigkeiten) sitzen darunter, mit Level und Upgrade-Pfeil über dem Porträt und Raserei links davon. Beide Optionen gibt es in den Tier-Einstellungen und in der Schnell-Einrichtung.",
            "Proc-Anzeige: Jeder Proc lässt sich statt als Grafik auch als Symbol zeigen, mit Zeit, Stapelzahl, Größe und Form. Die Symbole kannst du bei entsperrten Fenstern an die gewünschte Stelle ziehen.",
            "Proc-Anzeige: Alle Proc-Grafiken wurden in höherer Auflösung und mit glatteren Kanten neu erzeugt und sehen auf 2K- und 4K-Monitoren schärfer aus.",
            "Raserei-Proc: sitzt jetzt standardmäßig über den anderen und verblasst von rechts nach links.",
            "Fenster entsperren: Ein Zahnrad neben dem Schalter lässt dich wählen, welche Module verschoben werden können (standardmäßig alle).",
        },
    },
    {
        v = "1.4.1",
        en = {
            "Fixed 'Interface action failed because of an AddOn' errors: the warnings, cooldowns and other icons with click buttons no longer resize, move or hide in combat (this is done right after the fight), and the pet map no longer loads the world map itself.",
            "Quick install: the pet page now lets you choose which bars are shown (happiness, focus, level, experience, loyalty, abilities), and the Tranq rotation stays off until you switch it on.",
            "/hht blocked lists blocked actions of this addon, /hht trace finds the line that caused one.",
        },
        de = {
            "'Interface-Aktion fehlgeschlagen wegen eines AddOns'-Fehler behoben: Warnungen, Abklingzeiten und andere Icons mit Klickfläche ändern im Kampf nicht mehr Größe oder Position und werden nicht mehr ausgeblendet (das passiert direkt nach dem Kampf). Die Tier-Karte lädt die Weltkarte nicht mehr selbst.",
            "Schnell-Einrichtung: Die Tier-Seite lässt dich wählen, welche Balken angezeigt werden (Zufriedenheit, Fokus, Level, Erfahrung, Loyalität, Fähigkeiten), und die Tranq-Rotation bleibt aus, bis du sie einschaltest.",
            "/hht blocked listet blockierte Aktionen dieses Addons, /hht trace findet die Zeile, die eine ausgelöst hat.",
        },
    },
    {
        v = "1.4.0",
        en = {
            "Quick install: Hamingway the Hambringer guides you through every tool, one page at a time (on or off, position, size, look). It opens for new characters and once for existing ones. /hht setup starts it again any time, and skipping it changes nothing.",
            "Profiles: save your settings under a name, load, rename, copy and delete them, and export or import them as text. Imported text becomes a profile called 'Imported profile #1', '#2' and so on. Profiles are shared by all your characters.",
            "The quick install offers to take over the settings of another character or a profile on its first page.",
            "Swing timer: a mark and an optional colour for the last 0.5 s before the Auto Shot, so you can move until the bar reaches the grey line without delaying the shot.",
            "Swing timer and cast bar: 'Show when' (always, in combat, with a target) replaces 'Show only in combat'.",
            "Hamingway the Hambringer now helps on every settings page. The quick install also has a button to open the pet database.",
            "Minimap button: left or right click opens the settings, Shift + left click the pet database, Shift + right click locks or unlocks all frames.",
        },
        de = {
            "Schnell-Einrichtung: Hamingway der Hambringer führt dich Seite für Seite durch jedes Werkzeug (an oder aus, Position, Größe, Aussehen). Sie öffnet sich bei neuen Charakteren und einmal bei bestehenden. /hht setup startet sie jederzeit neu, und Überspringen ändert nichts.",
            "Profile: Speichere deine Einstellungen unter einem Namen, lade, benenne um, kopiere und lösche sie und exportiere oder importiere sie als Text. Importierter Text wird zu einem Profil namens 'Importiertes Profil #1', '#2' und so weiter. Profile gelten für alle deine Charaktere.",
            "Die Schnell-Einrichtung bietet auf der ersten Seite an, die Einstellungen eines anderen Charakters oder ein Profil zu übernehmen.",
            "Swing-Timer: Eine Markierung und optional eine Färbung für die letzten 0,5 s vor dem Auto-Shot, damit du dich bewegen kannst, bis die Leiste die graue Markierung erreicht, ohne den Schuss zu verzögern.",
            "Swing-Timer und Zauberleiste: 'Anzeigen wenn' (immer, im Kampf, mit Ziel) ersetzt 'Nur im Kampf anzeigen'.",
            "Hamingway der Hambringer hilft jetzt auf jeder Einstellungsseite. Die Schnell-Einrichtung hat außerdem einen Button, der die Tier-Datenbank öffnet.",
            "Minimap-Button: Links- oder Rechtsklick öffnet die Einstellungen, Shift + Linksklick die Tier-Datenbank, Shift + Rechtsklick sperrt oder entsperrt alle Fenster.",
        },
    },
    {
        v = "1.3.1",
        en = {
            "Pet database: removed ability ranks above level 60 (Bite 9, Claw 9, Gore 9, Cower 7, Screech 5, Scorpid Poison 5). They do not exist on WoW Forever, so the highest rank shown is now the real one.",
        },
        de = {
            "Tier-Datenbank: Fähigkeitsränge über Level 60 entfernt (Biss 9, Klaue 9, Aufspießen 9, Ducken 7, Kreischen 5, Skorpidgift 5). Sie existieren auf WoW Forever nicht, der höchste angezeigte Rang ist jetzt der echte.",
        },
    },
    {
        v = "1.3.0",
        en = {
            "New look: rounded windows and popups with themes, a banner header, tabs and a new icon set (Lucide). Popups adapt their width to their content.",
            "Beast popup (Pet watch): rebuilt with cards for stats, food, what the beast teaches and what the family learns. Food types have icons, and the stats and abilities have tooltips (abilities show the spell tooltip, green when you can learn a higher rank).",
            "Cooldowns: new layouts 'Individual icons' and 'One bar'. Icons are clickable and show the key, a tooltip and a tint when the ability is not usable.",
            "Move mode locks itself when combat starts, so frames with clickable buttons cannot get stuck.",
            "Keys with umlauts (for example the key U with umlaut) can now be bound for clicks. Right-click a key button to clear it.",
            "Pet feeder: the hunger warning now also appears when the pet is only content (yellow), not just unhappy. Can be switched off in the Pet feeder options.",
        },
        de = {
            "Neuer Look: Abgerundete Fenster und Popups mit Themes, Banner-Kopfzeile, Tabs und neuem Icon-Set (Lucide). Popups passen ihre Breite an den Inhalt an.",
            "Tier-Popup (Pet watch): Neu gebaut mit Karten für Werte, Futter, was das Tier lehrt und was die Familie lernt. Futterarten haben Icons, Werte und Fähigkeiten haben Tooltips (Fähigkeiten zeigen den Zauber-Tooltip, grün wenn du einen höheren Rang lernen kannst).",
            "Abklingzeiten: Neue Layouts 'Einzelne Icons' und 'Eine Leiste'. Icons sind klickbar und zeigen Taste, Tooltip und eine Färbung, wenn die Fähigkeit nicht nutzbar ist.",
            "Der Verschieben-Modus sperrt sich automatisch, wenn ein Kampf beginnt, damit Frames mit klickbaren Buttons nicht hängen bleiben.",
            "Tasten mit Umlauten (zum Beispiel Ü) lassen sich jetzt für Klicks belegen. Rechtsklick auf einen Tasten-Button löscht die Belegung.",
            "Begleiter-Futter: Die Hunger-Warnung erscheint jetzt auch, wenn der Begleiter nur zufrieden (gelb) ist, nicht erst bei unzufrieden. In den Optionen des Futter-Moduls abschaltbar.",
        },
    },
    {
        v = "1.2.7",
        en = {
            "Pet status: a yellow exclamation mark on the pet portrait shows when beasts in your current zone teach your pet a higher ability rank. Click it to open or close the zone list (greyed out and not clickable in combat). Can be switched off in the Pet status options.",
            "Pet ability alerts: the zone list now also appears after logging in or reloading, not only when you enter a new zone.",
        },
        de = {
            "Begleiter-Status: Ein gelbes Ausrufezeichen am Pet-Portrait zeigt, wenn Tiere in deiner aktuellen Zone deinem Begleiter einen höheren Fähigkeitsrang beibringen. Klick öffnet oder schließt die Zonenliste (im Kampf ausgegraut und nicht klickbar). In den Optionen des Begleiter-Status abschaltbar.",
            "Begleiter-Fähigkeiten-Hinweis: Die Zonenliste erscheint jetzt auch nach dem Einloggen oder /reload, nicht nur beim Betreten einer neuen Zone.",
        },
    },
    {
        v = "1.2.6",
        en = {
            "Pet training hint: Growl is now included, so you are told when your pet can learn a higher Growl rank.",
        },
        de = {
            "Pet-Training-Hinweis: Knurren (Growl) wird jetzt ebenfalls berücksichtigt, du wirst benachrichtigt, wenn dein Tier einen höheren Knurren-Rang lernen kann.",
        },
    },
    {
        v = "1.2.5",
        en = {
            "Cooldowns: the countdown numbers and the cooldown swipe on the icons are back.",
        },
        de = {
            "Abklingzeiten: Die Zahlen und der Cooldown-Kreis auf den Icons werden wieder angezeigt.",
        },
    },
    {
        v = "1.2.4",
        en = {
            "Warnings: fixed a Lua error when hovering the 'pet low health' icon. The icon no longer catches mouse clicks while it is faded out, so you no longer cast Mend Pet by accident.",
        },
        de = {
            "Warnungen: Lua-Fehler beim Überfahren des Icons 'Tier niedrige Gesundheit' behoben. Das ausgeblendete Icon fängt keine Mausklicks mehr ab, damit du nicht versehentlich Tier heilen wirkst.",
        },
    },
    {
        v = "1.2.3",
        en = {
            "Warnings: the 'pet low health' warning works again. The game hides the pet's health from addons, so the icon is now faded in by the game itself when the pet drops below your threshold, in and out of combat.",
            "/hht debug shows what the pet health warning can read.",
        },
        de = {
            "Warnungen: Die Warnung 'Tier niedrige Gesundheit' funktioniert wieder. Das Spiel verbirgt die Gesundheit des Tiers vor Addons, deshalb blendet jetzt das Spiel selbst das Icon ein, sobald das Tier unter deine Schwelle fällt, im und außerhalb des Kampfs.",
            "/hht debug zeigt, was die Tier-Gesundheitswarnung lesen kann.",
        },
    },
    {
        v = "1.2.2",
        en = {
            "Ammo vendors: positions and wares checked against the latest Questie data for Forever. Fixes vendors that were off the mark (for example in Redridge Mountains), vendors that sell only arrows or only bullets, and adds two missing vendors in Loch Modan and Ashenvale.",
        },
        de = {
            "Munitionshändler: Positionen und Waren mit den aktuellen Questie-Daten für Forever abgeglichen. Behebt falsch eingetragene Händler (zum Beispiel im Rotkammgebirge), Händler die nur Pfeile oder nur Kugeln verkaufen, und ergänzt zwei fehlende Händler in Loch Modan und Ashenvale.",
        },
    },
    {
        v = "1.2.1",
        en = {
            "Ammo upgrades: better quivers and ammo pouches are no longer suggested when you already wear or carry a better one, and worn quivers are now detected correctly. Ammo you already carry also hides the worse suggestions.",
            "Ammo upgrades: hovering a suggestion shows the item tooltip and where to get it.",
            "Ammo list: damage of Miniature Cannon Balls and the source of Explosive Arrow corrected.",
            "/hht ammo debug prints what the ammo and quiver detection sees.",
        },
        de = {
            "Munitions-Aufwertungen: Bessere Köcher und Munitionsbeutel werden nicht mehr vorgeschlagen, wenn du schon einen besseren trägst oder dabeihast, getragene Köcher werden jetzt richtig erkannt. Auch Munition, die du schon dabeihast, blendet schlechtere Vorschläge aus.",
            "Munitions-Aufwertungen: Beim Überfahren eines Vorschlags erscheint der Gegenstands-Tooltip samt Bezugsquelle.",
            "Munitionsliste: Schaden der Miniature Cannon Balls und Quelle der Explosive Arrow korrigiert.",
            "/hht ammo debug zeigt, was die Munitions- und Köcher-Erkennung sieht.",
        },
    },
    {
        v = "1.2.0",
        en = {
            "New module Aspect and tracking: one button and key each, toggle between two spells, Shift, Ctrl and Alt variants. A small X on the tracking icon turns tracking off.",
            "Ammo: a green arrow appears when better ammo for your level is in your bags. Click it to see and equip the upgrades. It also suggests better quivers (arrows) and ammo pouches (bullets), and engineer-crafted ammo can be switched on.",
            "Pet feeder: feeding now also works with its own key. New warnings when the pet gets unhappy (optional sound) and when pet food runs low. Buff food is no longer picked automatically. With the Pet feeder on, the Warnings module can also show a hungry pet and low food as icons.",
            "Warnings: pet low health (threshold adjustable), hurt pet out of Mend Pet range, and Growl autocast on. A click on the Growl warning switches the autocast off, right-click hides it until reload.",
            "Warnings: Aspect of the Pack in a dungeon or raid is flagged (can be set to every zone). A click switches to your preferred aspect.",
            "Tracking: Find Herbs, Find Minerals, Find Fish and Find Treasure can now be used on the tracking button.",
            "This window: after an update it shows what is new. /hht news opens it any time.",
        },
        de = {
            "Neues Modul Aspekt und Aufspüren: je ein Knopf und eine Taste, Wechsel zwischen zwei Zaubern, Shift-, Strg- und Alt-Varianten. Ein kleines X am Aufspüren-Symbol schaltet es aus.",
            "Munition: ein grüner Pfeil erscheint, wenn bessere Munition für deine Stufe in den Taschen liegt. Klick zeigt die Aufwertungen und legt sie an. Er schlägt auch bessere Köcher (Pfeile) und Munitionsbeutel (Kugeln) vor, Munition von Ingenieuren lässt sich zuschalten.",
            "Tier füttern: Füttern geht jetzt auch per eigener Taste. Neue Warnungen, wenn der Begleiter unzufrieden wird (Ton optional) und wenn das Futter knapp wird. Buff-Futter wird nicht mehr automatisch gewählt. Bei aktivem Begleiter-Futter zeigt das Warnungen-Modul auch hungrigen Begleiter und knappes Futter als Symbol.",
            "Warnungen: Begleiter verletzt (Schwelle einstellbar), verletzter Begleiter außer Heilreichweite und Knurren auf Autocast. Ein Klick auf die Knurren-Warnung schaltet den Autocast aus, Rechtsklick blendet sie bis zum Neuladen aus.",
            "Warnungen: Aspekt des Rudels in Dungeon oder Schlachtzug wird gemeldet (auf Wunsch überall). Ein Klick wechselt zu deinem bevorzugten Aspekt.",
            "Aufspüren: Kräuter, Erz, Fische und Schätze finden lassen sich jetzt auf dem Aufspüren-Knopf nutzen.",
            "Dieses Fenster: nach einem Update zeigt es, was neu ist. /hht news öffnet es jederzeit.",
        },
    },
    {
        v = "1.1.1",
        en = { "Pet training hint now also works for Great Stamina and Natural Armor." },
        de = { "Der Begleiter-Training-Hinweis greift jetzt auch bei Große Ausdauer und Natürliche Rüstung." },
    },
    {
        v = "1.1.0",
        en = {
            "Pet guide: new Guide tab in the pet database and a one-time hint at level 10.",
            "Zone upgrade list: entering a zone lists all beasts there that teach one of your pets a higher rank.",
            "Rare and wishlist alerts redesigned, with family role, diet, taught abilities and 3D model.",
        },
        de = {
            "Tierratgeber: neuer Ratgeber-Reiter in der Tierdatenbank und ein einmaliger Hinweis auf Stufe 10.",
            "Zonen-Liste: beim Betreten einer Zone werden alle Tiere gelistet, die einem deiner Begleiter einen höheren Rang beibringen.",
            "Hinweise zu seltenen und Wunschlisten-Tieren neu gestaltet, mit Familienrolle, Nahrung, lehrbaren Fähigkeiten und 3D-Modell.",
        },
    },
}

local WN = {}
HHT.WhatsNew = WN
local D = HHT.Dwarf

local function parse(v)
    if type(v) ~= "string" then return nil end
    local t = {}
    for n in v:gmatch("%d+") do t[#t + 1] = tonumber(n) end
    return #t > 0 and t or nil
end

local function newer(a, b)
    for i = 1, math.max(#a, #b) do
        local x, y = a[i] or 0, b[i] or 0
        if x ~= y then return x > y end
    end
    return false
end

-- ---------------------------------------------------------------------------
-- Window
-- ---------------------------------------------------------------------------
local WIDTH, CONTENT_W, MAX_BODY = 470, 442 - 20, 340
local win

-- What the dwarf says on top of the window.
local SAY = {
    latest = {
        en = "Fresh from the forge, hunter! Here be what changed in version %s.",
        de = "Frisch aus der Schmiede, Jäger! Das hat sich in Version %s geändert.",
    },
    since = {
        en = "Ye missed a few forgings, hunter! Here be everything since version %s.",
        de = "Du hast ein paar Schmiedegänge verpasst, Jäger! Das ist alles seit Version %s.",
    },
    all = {
        en = "Ye want the whole ledger? Aye, here be every change since me first hammer swing.",
        de = "Du willst das ganze Hauptbuch? Na gut, hier ist jede Änderung seit meinem ersten Hammerschlag.",
    },
}

local function Window()
    if win then return win end
    local L = HHT.L
    win = UI.Window("HHTWhatsNew", WIDTH, 300, L("What's new") .. " - Hamingway's HunterTools")
    win:SetPoint("CENTER", UIParent, "CENTER", 0, 120)
    win:Hide()
    if UISpecialFrames then table.insert(UISpecialFrames, "HHTWhatsNew") end

    win.dwarf = HHT.Dwarf.New(win, WIDTH - 28)
    win.dwarf:SetPoint("TOPLEFT", win, "TOPLEFT", 14, -40)

    local sf = CreateFrame("ScrollFrame", nil, win)
    sf:SetPoint("TOPLEFT", win, "TOPLEFT", 14, -40)
    sf:SetPoint("TOPRIGHT", win, "TOPRIGHT", -14, -40)
    local content = CreateFrame("Frame", nil, sf)
    content:SetWidth(CONTENT_W + 20)
    content:SetHeight(1)
    sf:SetScrollChild(content)
    win.updateBar = UI.ScrollBar(sf, content, 8, 40)
    win.scroll, win.content, win.rows = sf, content, {}

    local chk = UI.Check(win, L("Show this window after updates"),
        function() local g = HHT.db and HHT.db.general; return not (g and g.whatsNew == false) end,
        function(v) if HHT.db then HHT.db.general.whatsNew = v and true or false end end)
    chk:SetPoint("BOTTOMLEFT", win, "BOTTOMLEFT", 14, 12)
    win.chk = chk

    local close = UI.Button(win, 100, 22, L("Close"), function() win:Hide() end)
    close:SetPoint("BOTTOMRIGHT", win, "BOTTOMRIGHT", -14, 11)
    return win
end

local function Row(i, size)
    local fs = win.rows[i]
    if not fs then
        fs = UI.Text(win.content, "", size)
        fs:SetJustifyH("LEFT")
        fs:SetJustifyV("TOP")
        win.rows[i] = fs
    end
    if fs:SetFont(UI.FONT, size, "") == false then fs:SetFont(STANDARD_TEXT_FONT, size, "") end
    fs:Show()
    return fs
end

-- entries: list of NOTES entries to show, newest first.
local function Fill(entries)
    local L = HHT.L
    local lang = HHT.CurrentLang()
    local a = UI.ACCENT
    local n, y = 0, 2
    for _, e in ipairs(entries) do
        if y > 2 then y = y + 10 end
        n = n + 1
        local head = Row(n, 13)
        head:SetTextColor(a[1], a[2], a[3])
        head:SetWidth(CONTENT_W)
        head:ClearAllPoints()
        head:SetPoint("TOPLEFT", win.content, "TOPLEFT", 0, -y)
        head:SetText(string.format(L("Version %s"), e.v))
        y = y + head:GetStringHeight() + 5
        local items = e[lang] or e.en or {}
        if #items == 0 then items = { L("No notes for this version.") } end
        for _, line in ipairs(items) do
            n = n + 1
            local fs = Row(n, 12)
            fs:SetTextColor(0.92, 0.94, 0.97)
            fs:SetWidth(CONTENT_W - 14)
            fs:ClearAllPoints()
            fs:SetPoint("TOPLEFT", win.content, "TOPLEFT", 14, -y)
            fs:SetText("- " .. line)
            y = y + fs:GetStringHeight() + 4
        end
    end
    for i = n + 1, #win.rows do win.rows[i]:Hide() end
    local top = 40 + win.dwarf:GetHeight() + 10
    win.scroll:ClearAllPoints()
    win.scroll:SetPoint("TOPLEFT", win, "TOPLEFT", 14, -top)
    win.scroll:SetPoint("TOPRIGHT", win, "TOPRIGHT", -14, -top)
    win.content:SetHeight(y + 4)
    local body = math.min(y + 4, MAX_BODY)
    win.scroll:SetHeight(body)
    win:SetHeight(top + body + 12 + 44)
    win.scroll:SetVerticalScroll(0)
    win.updateBar()
end

-- entries: NOTES entries to show (newest first) or "all".
function WN.Open(entries)
    local w = Window()
    local line
    if entries == "all" then
        entries = NOTES
        line = D.Pick(SAY.all)
    elseif entries and #entries > 1 then
        line = D.Pick(SAY.since, entries[#entries].v)
    end
    if not entries or #entries == 0 then entries = { NOTES[1] } end
    line = line or D.Pick(SAY.latest, entries[1].v)
    w:Show()
    w.dwarf:Say(line)
    Fill(entries)
    w.chk:Refresh()
    WN.Dock()
end

-- Sits beside the quick install while that is open, so both can be read together.
function WN.Dock()
    if not (win and win:IsShown()) then return end
    local setup = _G.HHTSetup
    if setup and setup:IsShown() then
        win:ClearAllPoints()
        local adopt = _G.HHTSetupAdopt
        if adopt and adopt:IsShown() and adopt:GetLeft() and setup:GetRight() then
            -- stacked under the settings-takeover panel on the same side
            if adopt:GetLeft() >= setup:GetRight() then
                win:SetPoint("TOPLEFT", adopt, "BOTTOMLEFT", 0, -8)
            else
                win:SetPoint("TOPRIGHT", adopt, "BOTTOMRIGHT", 0, -8)
            end
        elseif (UIParent:GetRight() or 0) - (setup:GetRight() or 0) >= WIDTH + 8 then
            win:SetPoint("TOPLEFT", setup, "TOPRIGHT", 8, 0)
        else
            win:SetPoint("TOPRIGHT", setup, "TOPLEFT", -8, 0)
        end
        win.docked = true
    elseif win.docked then
        win.docked = nil
        win:ClearAllPoints()
        win:SetPoint("CENTER", UIParent, "CENTER", 0, 120)
    end
end

-- Notes of versions newer than `old` up to the installed version (only the installed one when old is unknown).
local function Pending(old)
    local cur, op = parse(HHT.version), old and parse(old)
    local list = {}
    if not cur then return list end
    for _, e in ipairs(NOTES) do
        local p = parse(e.v)
        if p and not newer(p, cur) and (op and newer(p, op) or (not op and not newer(cur, p))) then
            list[#list + 1] = e
        end
    end
    return list
end

-- ---------------------------------------------------------------------------
-- Login check: opens once per character when the installed version changes.
-- ---------------------------------------------------------------------------
local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_LOGIN")
ev:SetScript("OnEvent", function()
    if not HHT.db then return end
    local g = HHT.db.general
    local old = g.seenVersion
    if old == HHT.version then return end
    g.seenVersion = HHT.version
    if HHT.firstRun or g.whatsNew == false then return end
    local list = Pending(old)
    if #list == 0 then return end
    C_Timer.After(6, function()
        if HHT.db then WN.Open(list) end
    end)
end)
