#import "@preview/bookly:5.2.0": *
#import "../utils.typ": *

#set figure(placement: auto)

地图是对某一地理区域的可视化呈现，通常标出自然地貌（河流、山脉、道路）与人文地标（建筑、纪念碑、景点）。小作文的地图题多给两到三期，展示同一地点随时间的变化，比如城市扩张、交通网络延伸、区域开发；你要描述某一处发生了哪些变化，或比较不同时期的布局。

写地图题，方位与图例要先看清，再逐项对照新增、拆除、替换和移位，挑最显著的几处写。语言上用 locate / position / adjacent / nearby 等方位词，配合被动语态与过去、现在、将来时态，只描述变化、不解释原因。


==== 学生宿舍两期平面

#prompt(src: "2025-01")[
  The plans below（@学生宿舍两期平面）show a student accommodation building in 2010 and now.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/学生宿舍两期平面.png", width: 85%),
  supplement: [图],
  caption: [学生宿舍两期平面])<学生宿舍两期平面>

#resp(src: "某考生")[
The plans show how an accommodation building for students has changed from 2010 until the present.

In 2010 the under-roof housing plan was slightly smaller than what it is now. Previously, there were more outdoor garden areas. There has been various changes done under the roof as well. In 2010 the original design was to only have three student bedrooms with one bathroom to share. Now, the design shows that there are 5 bedrooms, four will need to share a bathroom and the fifth bedroom has an en-suite room.

To make the extra bedroom possible, the architect removed the living room and changed it into a bedroom. The kitchen now doubles up as a place to cook as well as socialize. The hallway is also slightly smaller to accommodate the en-suite room.

In 2010 there were three outdoor designated gardens. One at the back, one at the front and one on the left hand side of the student residence. Presently, there is only one at the back of the accommodation. The garden behind the residence is slightly longer, however, the outdoor area next to the living room does not exist. The garden area at the front is now a parking area for cars.]

#appraise(ta:9, cc:9, lr:9, gra:8.5)[这篇是地图题的高分范文，值得照着学。概述起手就点出室内面积变大、户外花园减少、卧室从三间增到五间，主变化抓得准；主体一段讲室内改造、一段讲室外，两期对比有条不紊，读起来毫不混乱。

图上的信息几乎都照顾到了：En-suite、Kitchen/Social area、前院改停车场、花园从三处减到一处，一一对应，没有遗漏也没有臆造。作者把"室内"和"室外"拆成两段来讲，每段再按变化点推进，这种分组方式让地图题的众多细节变得好记好写，是很值得借鉴的结构。

语言也贴合地图题的要求。Previously、Now、Presently 把两期清楚切换，There has been、changed it into、doubles up as 等表达把"改建/替换/新增"写具体；方位词 at the back、at the front、on the left hand side 交代位置准确，被动与主动交替，句式不单调。

概述抓主线、主体分空间、细节对得上图，这篇把地图题的要点都做到了，通篇没有一句议论或图外信息。照这个"室内—室外"的分段思路来写两期地图，很容易把变化写清楚。]

==== 公园的变迁

#prompt(src: "剑14-4")[
  The plans below（@公园的变迁）show a public park when it first opened in 1920 and the same park today.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/公园今昔布局变化.png", width: 70%),
  supplement: [图],
  caption: [公园的变迁])<公园的变迁>

#resp[
These plans illustrate the Grange Park in 1920 and how it looks today.

Overall, the park can be accessed from Arnold Avenue by the north entrance and from Eldon Street by the south entrance. In the old plan, the various features were scattered around in the park, whereas today, the new features occupy clearly delineated areas in the park, with an emphasis on public service.

In 1920, a water fountain stood at the center of Grange Park. To the left of it was a stage for musicians, in the form of a pavilion. There were three rose gardens and many seats built next to the wall all around the park, a pond for water plants at the upper-right corner, and a glasshouse at the bottom right, next to the entrance from Eldon Street.

In today's plan, the old fountain at the center is replaced by a big, square rose garden surrounded by seats. The musician's pavilion is transformed into a large amphitheater for concerts. A cafe and a children's play area now stand in the upper-right corner, taking the place of the old pond and a nearby rose garden. Moreover, a beautiful water feature can be found where the glasshouse used to be, showing a pond and a small waterfall. Finally, a third entrance from underground car park is added, just to the right of the water feature.]

#appraise(ta:8, cc:8, lr:8, gra:8)[两图对比写得很顺，按 1920 和今天分段，空间顺序（中心、左上、右上、右下）交代得有条理，概述用 scattered 和 clearly delineated areas 概括布局从散到整，抓住了要点。数据核对无误：1920 年确实有 three rose gardens（左上、右上、左下各一处），右上角水池旁的那个玫瑰园也没写错，原文这里是对的。

概述开头那句 the park can be accessed from Arnold Avenue ... and from Eldon Street 是两个时期都有的静态信息，放在概述里占位置，建议换成真正的变化，比如游乐区、咖啡馆、水景这些新增设施取代了旧景点。

几处措辞可以换种说法：

- various features were scattered around → features were spread out，去掉 various；
- clearly delineated areas → distinct zones，前者略书面；
- a beautiful water feature → 删掉 beautiful，地图题不带主观评价，直接说 a water feature with a pond and a small waterfall；
- taking the place of → replacing；
- took the place of the old pond and a nearby rose garden 里那个玫瑰园在左上方，离右上角水池不近，nearby 站不住，改成 the rose garden in the top-left corner。

描述 1920 年状态时统一用过去时，stood、was 都用对了。把概述修一修就更扎实。]

==== 学校场地改建规划

#prompt(src: "2014-07")[
  The diagrams below（@学校场地改建规划） show the site of a school in 2004 and the plan for changes to the school site in 2024.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/学校场地改建规划.png", width: 70%),
  supplement: [图],
  caption: [学校场地改建规划])<学校场地改建规划>

#resp(src: "某考生")[
The two pictures compare the layout of a school as it was in the year 2004 with a proposed site design for the year 2024.

It is clear that the main change for 2024 involves the addition of a new school building. The school will then be able to accommodate a considerably larger number of students.

In 2004, there were 600 pupils attending the school, and the two school buildings were separated by a path running from the main entrance to the sports field. By 2024, it is expected that there will be 1000 pupils, and a third building will have been constructed. Furthermore, the plan is to join the two original buildings together, creating a shorter path that links the buildings only.

As the third building and a second car park will be built on the site of the original sports field, a new, smaller sports field will need to be laid. A new road will also be built from the main entrance to the second car park. Finally, no changes will be made to the main entrance and original car park.
]

#appraise(ta:8, cc:8, lr:8, gra:8)[结构规整，第二段概述直接点出新增校舍、扩容招生两个核心变化，判断准确；主体先讲 2004 年现状，再讲 2024 年新建校舍、连接通道、球场迁移和新路，学生数 600 到 1000、两栋到三栋、第二停车场等数据都对得上图，末尾说明主入口和原停车场不变，收尾完整。

可优化的地方集中在句子层面：As the third building and a second car park will be built on the site of the original sports field, a new, smaller sports field will need to be laid 一句偏长，可拆成 The third building and a second car park will occupy the old sports field. A smaller replacement field will be created elsewhere.

措辞的细节还有提升空间：

- as it was in the year 2004 → as it was in 2004；
- a considerably larger number of students → many more students；
- laid → created 或 laid out，更自然；
- with a proposed site design for the year 2024 → for 2024；
- the two original buildings → the two existing buildings。

时态上，规划部分一直用 will 和 will have been constructed，和 2004 年的过去时区分得清楚，这是这篇的长处。把长句拆开、搭配顺一下即可。]

==== 城市医院的变迁

#prompt(src: "剑13-1")[
  The two maps below（@城市医院的变迁）show road access to a city hospital in 2007 and in 2010.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/医院道路通达变化.png", width: 70%), 
  supplement: [图],
  caption: [城市医院的变迁])<城市医院的变迁>

#resp[
The maps compare the road infrastructure round a city hospital in 2010 to what it was back in 2007.

Overall, access to the hospital has been greatly improved in the 2010 plan by the separation of public and staff parking areas as well as the introduction of a new bus station. The road system is also enhanced by incorporating two roundabouts.

In the 2007 map, the city hospital was surrounded by a ring road which was connected to the horizontal (west-east) City Road in the south by a vertical Hospital Road. To the west of the Hospital Road is a parking area shared by staff and the public. A single entrance to the hospital is found at the north of this car park.

In 2010, a number of improvements were made to the road system. First, a new bus station was added to the west side of the Hospital Road, which had been unoccupied in the 2007 plan. This bus station was connected to two roundabouts, also newly introduced, at the junction points where the Hospital Road met the Ring Road in the north as well as the City Road in the south. What's more, a new, large area specific for public parking was found to the east side of the Ring Road, thus offloading the traffic in the original car park in the south which was now reserved for staff use only.]

#appraise(ta:8, cc:8, lr:7.5, gra:8)[结构标准，四段式，引言交代两张图，概述点出停车区分流、新公交站和环岛三个主要变化，主体按 2007、2010 分别展开，读起来清楚。概述里 access has been greatly improved 的判断没错，但最显眼的变化其实是南北两个环岛把原本笔直的 Hospital Road 截断改道，这一点只在主体末尾提了一句，建议提到概述里，和停车分流并列。

细节上，原文说 2007 年停车场 a single entrance ... at the north，图上这一带其实是 Hospital Road 通向医院的开口，写成 the car park was accessed from Hospital Road 更准确。

几处措辞升级：

- round a city hospital → around a city hospital；
- a new, large area specific for public parking → an area dedicated to public parking，specific for 不地道；
- was found to the east → was laid out to the east 或 sits to the east，描述位置用 was found 别扭；
- offloading the traffic → easing congestion 或 relieving pressure on the old car park，offload 偏口语；
- a single entrance → a single access point，和上面的 accessed 呼应。

整体时态统一用过去时，没问题。把这些搭配理顺，读感就顺了。]

==== 机场规划

#prompt(src: "剑16-3")[
  The plans below（@机场规划）show the site of an airport now and how it will look after redevelopment next year.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/机场改扩建布局.png", width: 70%), 
  supplement: [图], 
  caption: [机场规划])<机场规划>

#resp[
These plans compare the layout of southwest airport as of today with how the new airport will look like after redevelopment.

Overall, the number of boarding gates will be more than doubled compared to the current capacity. Moreover, various facilities and services will be either incorporated or upgraded in the airport next year.

The airport currently has 8 boarding gates surrounding a rectangular waiting hall. In the new plan, the waiting hall will be transformed to a much larger, Y-shaped area accommodating 18 boarding gates. Also, the walkway in the hall will be replaced by a sky train to cover the longer distance. The checks for passport control, security, and customs will remain where they are.

In the departures hall, a new bag drop platform will be added where the old check-in desk, which will be relocated just opposite the bag drop, stands. Consequently, the Cafe will move to be near the entrance. Even more facilities will be incorporated in the arrivals hall which is currently quite empty, and this will include another Cafe, an ATM terminal, and a car hire just to the right hand side of the entrance.]

#appraise(ta:8, cc:8, lr:8, gra:7)[动态图写得清楚，8 个登机口扩到 18 个、候机厅改成 Y 形、步行道换 sky train，主干变化都抓到了，概述里 more than doubled 的判断准确。主体按候机区、离港、到港三块展开，位置关系（just opposite / to the right hand side of the entrance）交代得明白。

语法上有一个硬伤要改：开头 how the new airport will look like after redevelopment 不能把 how 和 look like 搭在一起，要么改成 what the new airport will look like，要么改成 how the new airport will look。

遣词上的提升点：

- will be transformed to → will be converted into；
- incorporated 在前后段重复出现 → 后一处换成 added；
- just to the right hand side of the entrance → just to the right of the entrance；
- Cafe 的大小写不统一，正文里选一种到底。

句子层面，where the old check-in desk, which will be relocated just opposite the bag drop, stands 一句里 will 和 stands 时态混着，拆成两句更好：A bag drop platform will replace the old check-in desk, which will move to a spot opposite it. 规划图用 will 和 will be done 表示将来，全文时态一致，这点做得好。把那处语法错误修掉，分数能再上一个台阶。]

==== 海港的变迁

#prompt(src: "剑19-2")[
  The plans below（@海港的变迁）show a harbour in 2000 and how it looks today.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/港口今昔布局变化.png", width: 65%),
  supplement: [图],
  caption: [海港的变迁])<海港的变迁>

#resp[
Porth Harbour lies to the east of the main road. The plans juxtapose the harbour's layout in 2000 and today.

It is apparent from the plans that, with the exception of the addition of one dock, the harbour's outline has not changed much over the years. Some renovations have also taken place on the spit of land in the southern part of the harbour.

In 2000, Porth Harbour consisted of two docks on the north coast, two rectangular marinas on the west coast (the small one for private yachts and the big one for fishing boats), and two car parks and a shed for showers and toilets just between the main road and the marinas. In the south, a spit of land extends into the sea on which stood a disused castle with a public beach.

Today, a new dock has been added next to the older two. Also, the castle is converted to a hotel with its private beach. Another change is that the use of the two marinas has switched place: the big one is used for fishing boats now.]

#appraise(ta:7, cc:7.5, lr:7, gra:7)[两图对照的结构在，先交代位置，再概述，然后按 2000 年、今天分述，读起来不乱。但概述只点了新增一个 dock 和南边 spit 的改造，漏掉两个码头用途互换、新增咖啡馆商店和淋浴停车设施这些同样显眼的变化，概述偏薄，建议把 marina 用途对调、南端城堡改酒店并私有化海滩也提一句。

有一处图意读反了，要改：原文说 2000 年两个 marina 是小码头停私人游艇、大码头停渔船，这没错；但结尾说 the big one is used for fishing boats now 就不对了——今天图上大的那个（下方）是私人游艇，小的（上方）才是渔船，两者确实对调，只是方向写反，应改为 the big one is now used by private yachts。

几处措辞一并理顺：

- The plans juxtapose → The plans compare，juxtapose 偏生僻；
- the use of the two marinas has switched place → switched places 或 has been reversed；
- is converted to a hotel → was converted into a hotel，与全篇过去时一致；
- with its private beach → with a private beach；
- a spit of land extends into the sea on which stood → extends 和 stood 时态打架，描述 2000 年统一成 extended。

把概述补厚、这处对调纠正，文章就完整了。]

==== 农场的变迁

#prompt(src: "剑20-2")[
  The plans below（@农场的变迁）show the site of a farm in 1950 and the same site today.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/农场今昔布局变化.png", width: 70%),
  supplement: [图],
  caption: [农场的变迁])<农场的变迁>

#resp[
Beechwood Farm is surrounded by country road to the north-west and a winding river in the south, which crosses the country road and flows south-eastward before it bends up north again.

In the 1950s, the farm was divided by a field track in the middle. Between the track and the river lied, from west to the east, a fruit trees field, a soft fruits field, a vegetables field, and a living area which contained a chickens pen, a farmhouse, and a barn by the side of the track. To the north of the track is a pasture for sheep.

But today, Beechwood Farm has changed in quite a few places. First, the field track is upgraded to become roads. There is a new farm shop in the fruit trees field just beside the road. The old barn is converted to holiday cottages, and a new, smaller barn is added, connecting to the road. In what used to be the sheep pasture lie a camping field in the west where tents are made under the shade of a nice grove, and a power field in the east where many solar panels are erected. Both new fields come with a parking lot connected to the road.]

#appraise(ta:6.5, cc:7, lr:6.5, gra:7)[细节铺得不错，1950 年的田块从西到东、今天的露营区和太阳能区都交代到了，方位词（to the north of / in the west / in the east）用得清楚。但全文最大的问题是缺一个真正的概述段：开头写河流公路的位置，接着直接进 1950 年细节，再进今天，没有一句话概括农场从纯农业用地转向休闲、商住用途这个总变化。地图题没有 overview 是要扣分的，建议在主体第一段前补一段，点出 track 升级成路、谷仓改度假屋、牧草地变成露营和太阳能区这几项主变化。

语言上有几处硬伤，用词可以更精准：

- Between the track and the river lied → lay，lied 是"撒谎"的过去式，表"位于"用 lay；
- a fruit trees field → an orchard；a soft fruits field → a field of soft fruit；
- a chickens pen → a chicken coop 或 chicken pen；
- where tents are made → tents are pitched，搭帐篷不是 make tents；
- a power field → a solar-panel field，更直观；
- a nice grove → 删掉 nice，地图题不夹主观形容。

把概述补上、这几处搭配修一修，文章的完整度和语言分会明显提升。]
