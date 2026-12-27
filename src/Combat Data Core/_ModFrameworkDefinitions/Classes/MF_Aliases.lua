---@alias ComponentSize 1|5 the amount of hangar slots used in construction

---@alias GameComponentType 1|2|3|4|5|6|7|8|9|10|11|94|95|96|97|98|99 the type of component

---@alias WeaponType "white"|"red"|"blue"|"yellow" the type of weapon (white = kinetic, red = missiles, blue = energy, yellow = thermal)

---@alias ResearchCondition 0|1|2|3 condition (0-closed, 1-opened, 2-researching, 3-researched)

---@alias ModuleType 1|2|3|4|5 module type (1-aux, 2-motor, 3-reactor, 4-gun, 5-cabin)

---@alias PilotVoices "male_indian"|"male_hispanic"|"male_aa"|"male_slovakian"|"male_romanian"|"male_russian"|"male_moroccan"|"male_scottish"|"female_italian"|"female_irish"|"female_japanese" the voice used by the pilot

---@alias PilotNames "BOB"|"MARK"|"DOM"|"JOE"|"JENIPHER"|"BARBARA"|"ZED"|"FREEZ"|"DONALD"|"ELLEN"|"GREGORY" the names of the existing pilots

---the possible research positions
---@alias ResearchPosition 0|1|2|3|4|5|6|7|8|9|10|11|12|13|14|15|16|17|18|19|20|21|22|23|24|25|26|27|28|29|30|31|32|33|34|35|36|37|38|39|40|41|42|43|44|45|46|47|48|49|50|51|52|53|54|55|56|57|58|59|60|61|62|63|64|65|66|67|68|69|70|71|72|73|74|75|76|77|78|79|80|81|82|83|84|85|86|87|88|89|90|91|92|93|94|95|96|97|98|99|100|101|102|103|104|105|106|107|108|109|110|111|112|113|114|115|116|117|118|119|120|121|122|123|124|125|126|127|128|129|130|131|132|133|134|135|136|137|138|139|140|141|142|143|144|145|146|147|148|149

---@alias LocalizationSections "WeaponDescription"|"ResearchDescription"|"PilotWorkExperience"|"ShopDescription"|"SettingsMenu"|"Custom" the sections for localization

---@alias ReactorType 1|2|3 the type of reactor (1 = ICE, 2 = Fission, 3 = Fusion)

---@alias ReactorModuleType 6|7|8|9|10|11|12|13|14 Reactor module type.