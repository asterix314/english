#import "@preview/bookly:5.2.0": *
#import "../utils.typ": *

#set figure(placement: auto)

流程图用一步步的图示展示某个过程或系统的运作，可以是生产制造的流程、自然生物的过程，也可以是一个装置或系统的示意图。它的目的在于呈现事件的先后顺序，以及各环节如何连接、如何相互作用。小作文里你要描述这个过程如何运作、指出投入与产出，以及各环节之间的关系。

写流程图，先分清线性（有明确起止点）还是循环（周而复始），再数清步骤、划分阶段，用顺序词与被动语态串起来。常用的词有 sequence / progression / input / output / interact 等；只客观描述步骤，不加入个人评价。


==== 混凝土帆布储水仓建造

#prompt(src: "2025-03")[
  The diagram below（@混凝土帆布储水仓建造）shows the stages in making a storage area from concrete canvas.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/混凝土帆布储水仓建造.png", width: 100%),
  supplement: [图],
  caption: [混凝土帆布储水仓建造])<混凝土帆布储水仓建造>

#resp(src: "某考生", ord: 1)[
The given diagram illustrates the process of the storage area, which is made from a special material, namely concrete canvas. The process can be outlined in eight consecutive steps, beginning with the manufacturing of the concrete canvas and culminating with storing of goods.

Firstly, the concrete canvas is produced as a three-layers composite. It consists of a fibrous top surface, a layer of dry concrete, and a waterproof layer. The features of each layer play different roles in later usage in terms of ductility and stability. The finished product of the concrete canvas is then packaged in boxes and delivered by truck to the construction site, where the boxes are unwrapped, and the canvas inside is taken out.

In the next stage, the concrete canvas is spread by means of a rope drawn by a vehicle. In order to fix the canvas on the ground, pegs are used and hammered every ten meters along each side of the canvas. After that, on one end of the spread canvas, a door is installed as the entrance of the storage. The covered space between the canvas and the underground is then pumped up and expanded with the aid of a blower machine. Following that, water is sprinkled over the surface of the swollen canvas and reacted with dry concrete with the aim of generating a hard shell for storage. Thus, the form of storage is constructed. After a set period of around 20 to 24 hours, the storage can be put into use.]

#appraise(ta:9, cc:8.5, lr:8.5, gra:8)[这篇的语言密度明显高于另一篇范文，three-layer composite、by means of a rope drawn by a vehicle、culminating with storing of goods 都用得有分寸，被动语态和衔接词（Firstly / In the next stage / After that / Following that / Thus）把八步串得连贯，一口气读完不散。三层材料、十米一根桩、二十到二十四小时这些细节也都对上了图，读图很细。

可打磨的地方不多，主要是几处搭配：

- three-layers composite → three-layer composite，复合形容词里 layer 用单数；
- the covered space between the canvas and the underground → the ground beneath it，underground 不搭；
- water is sprinkled ... and reacted with dry concrete → and reacts with，前后语态混了；
- with the aim of generating → to generate，更利落；
- culminating with storing of goods → ending with storage。

另外开头把概述并进了 introduction（outlined in eight consecutive steps, beginning with... and culminating with...），信息是够的，但 Task 1 更合适的做法还是单独起一段 Overview，把成品怎么来的一句话讲清。内容和技术细节都没问题，改完这几处小瑕就更干净。]

#resp(src: "某考生", ord: 2)[
The given diagram illustrates how a storage area can be created using concrete canvas.

Overall, the process involves in eight different steps which are manufacturing, delivering, unwrapping, spreading the material on the ground, the use of an air pump followed by the action of watering, setting and storing.

Firstly, the process of creating a storage area starts by manufacturing the concrete canvas which consists of three different layers: the top layer is called the fibrous top surface followed by a layer of dry concrete and a waterproof layer. Next, the material is delivered and unwrapped to be spread out on the ground surface. The spreading process involves in covering an area of 10 metres using pegs and a rope.

Then, under the covered area, some air is pumped through an air pump facing the door. This step is followed by a watering action that reaches 8 metres in height. Finally, the area is left setting for about 20-24 hours until the storage area is created.]

#appraise(ta:7.5, cc:7.5, lr:8, gra:8.5)[四段结构完整，开头交代是混凝土帆布搭储仓，主体按制造、运输、铺开、充气、浇水、凝固的顺序写，层次清楚。三层材料那句写得准确，纤维面层、干混凝土、防水层都对上了图；最后 20-24 小时凝固收尾也到位。

概述段有个明显问题：它把八步机械地列了一遍（manufacturing, delivering, unwrapping...），这更像 body 的提纲，不是 overview。概述应该概括主线——帆布运到现场铺开、充气成壳、浇水固化后使用——挑两三个大阶段说，不必把每一步都点名。

语法上 involves in 出现两次（概述和主体各一次），involves 是及物动词，后面直接跟宾语，去掉 in；The area is left setting 也不对，改成 is left to set for about 20 to 24 hours。还有一处数字要改：正文说浇水那步 reaches 8 metres in height，但图上充气阶段标的是约 4m，并没有 8 米，这是看错了刻度，按图改成 about 4 metres 更准确。

几处措辞可以顺手收紧：

- a watering action → watering；
- the use of an air pump followed by → pumping air followed by；
- is left setting → is left to set；
- involves in → involves，去掉多余的 in。

整体思路顺、覆盖全，把概述改得像概述、语法收干净，行文就利落了。]

==== 塑料瓶回收流程

#prompt(src: "剑16-4")[
  The diagram below（@塑料瓶回收流程）shows the process for recycling plastic bottles.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/塑料瓶回收流程.png", width: 70%),
  supplement: [图],
  caption: [塑料瓶回收流程])<塑料瓶回收流程>

#resp[
The flow chart illustrates how plastic bottles are recycled to make plastic new products.

Overall, the cycle incorporates 9 steps that take care of the collection and shredding of plastic waste as well as raw material production.

The cycle begins with the used plastic bottles in the waste bin. These are picked up together with other waste by garbage trucks and transferred to the recycling center, where they are sorted out for further processing. After that, the plastic bottles are compressed to take the air out of them, producing large, tightly packed blocks.

In the next step, the blocks are fed through a crushing machine to make small pieces of plastic, which are immediately washed. After cleaning, the pieces are poured into a shredding machine which produces pellets out of these pieces of plastic. These pellets of plastic are subsequently heated to form the raw material which is ready for use by various manufacturers, finding their ways to new end products such as bottles, containers, and bags etc.]

#appraise(ta:8.5, cc:8, lr:8, gra:8)[循环的起点（废瓶进回收箱）、压缩成块、压碎清洗、造粒加热、最后做成新产品，这条主线抓得准，overview 也点到了 collection、shredding 和 raw material production 三个环节，读得出全局。

Overview 里说整个过程 nine steps，这个数对得上图，但正文并没有把九步逐一数清，写 steps 反而让人以为要细数。改为概括两个阶段更自然：collection and processing of used bottles, followed by the production of raw material for new products。

细节和语法上仍有改进空间：

- make plastic new products → make new plastic products；
- finding their ways → finding its way，主语是单数；
- bags etc. → 前面已用 such as，删掉 etc.，留 bags 即可；
- shredding machine 与 crushing machine → 换着说，避免 machines 一口气重复。

These are picked up 里的 These 指代 used plastic bottles，没问题。结构完整，把概述写得更像概括、去掉两处小语法瑕疵，就达到 8 分水准了。]

==== 方便面制作流程

#prompt(src: "剑15-3")[
  The diagram below（@方便面制作流程）shows how instant noodles are manufactured.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/方便面生产流程.png", width: 75%),
  supplement: [图],
  caption: [方便面制作流程])<方便面制作流程>

#resp[
The diagram illustrates the manufacturing pipeline for instant noodle production.

Overall, flour is the basic ingredient for instant noodles, and water, oil, vegetables, and spices are added at proper stages. There are 8 steps involved in the whole process, transforming raw flour to instant noodle packs ready for sale.

The pipeline begins with truckfuls of flour stored in large silos. The flour is then mixed with water and oil, producing dough. The dough that comes out of the mixer is subsequently flattened by rollers into sheets, which are further cut up to become dough strips. After that, these dough strips are folded to form noodle discs, which are fried in cooking oil and then dried up.

In the next step, the fried and dried discs are placed into container cups together with vegetables and spices. These cups are then labeled and sealed up to become finished packs, completing the pipeline.]

#appraise(ta:8, cc:8, lr:8, gra:8)[八步从头到尾数得清清楚楚，面粉进筒仓、加水加油和面、过辊压片、切条、折成面饼、炸干、装杯加菜料、贴标封装，顺序和图上的编号完全一致，overview 也点到了主要原料和总步数，读起来很利落。

细节上，flour is stored in large silos 之前还有一步卡车运面粉进筒仓，可以补一句 delivered by truck to storage silos，过程就更完整。

小问题主要在词汇搭配：

- manufacturing pipeline for instant noodle production → the manufacturing process for instant noodles，前者绕口；
- truckfuls of flour → flour delivered by truck，和补的那一步呼应；
- at proper stages → at the appropriate stages；
- dried up、sealed up → dried、sealed，up 都可省。

语法没什么硬伤，主谓一致、被动语态和连接词都运用得当，把几处搭配提升一下就更好了。]

==== 水电站发电流程

#prompt(src: "剑14-3")[
  The diagram below（@水电站发电流程）shows how electricity is generated in a hydroelectric power station.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/水电站发电流程.png", width: 75%),
  supplement: [图],
  caption: [水电站发电流程])<水电站发电流程>

#resp[
The diagram shows the mid-section of a hydroelectric power station, illustrating how electricity is generated.

Overall, the level difference between two water reservoirs provides the energy source which is converted to electricity by the generator in the power station. During the night, water is pumped upstream to the higher level reservoir.

First, water is collected from rivers in the high-level reservoir which is surrounded by a dam. The bottom of the dam is open during daytime to let water flow downhill to the low-level reservoir where the power station sits. This intake of water is closed at night. The turbines of the generator is propelled by the inflow of upstream water, thus generating electricity which is transported by power lines to the national grid.

During the night, the turbines of the generator operate in reverse, pumping water from the low-level reservoir upstream, back to the high-level reservoir behind the dam. In this way, the superfluous electricity during night hours is converted back to the potential energy stored in the upstream water.]

#appraise(ta:8, cc:8, lr:8, gra:7.5)[这篇把水电站昼夜两套运转讲得很清楚：白天开闸放水、水流驱动涡轮机发电、电力送上国家电网，夜里反过来把水抽回高水位水库蓄能。overview 抓住了高低水位差这个能量来源，主线没问题。

语法上有一处明显错误：The turbines of the generator is propelled 主谓不一致，is 要改成 are；或者干脆说 the generator is propelled by the inflow of water。

这些措辞可以写得更地道：

- level difference between two water reservoirs → the difference in height between the two reservoirs；
- superfluous electricity during night hours → surplus electricity generated at night；
- transported by power lines → carried via power lines；
- is propelled → are propelled，顺手把主谓一致修掉。

结构上，概述段末尾提前说了夜间抽水，和最后一段内容有重复，概述只保留高低水库的能量关系即可，把夜间细节留给主体段。读图准确、步骤完整，把主谓一致和概述的重复处理掉，行文就完整了。]

==== 甘蔗制糖流程

#prompt(src: "剑16-2")[
  The diagram below（@甘蔗制糖流程）shows the manufacturing process for making sugar from sugar cane.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/甘蔗制糖流程.png", width: 75%),
  supplement: [图],
  caption: [甘蔗制糖流程])<甘蔗制糖流程>

#resp[
The flow chart demonstrates how sugar is manufactured. There are seven steps involved, from sugar canes in the fields to the sugar crystals as the end product.

The process starts with growing sugar canes which will be ready for extraction in about 12 to 18 months. They are then harvested either manually or using machines such as combines. The leaves and roots are cut off in this step, yielding only the sugar-rich canes. After that, these sugar canes are then fed through a crushing machine which produces sugar juice from the canes.

The next step involves a limestone filter through which flows the raw juice extracted by the crushing machine. The purified sugary liquid is then heated inside a large evaporator to remove much of the water, and the juice is condensed to become syrup. To get rid of the remaining water from the syrup, it is processed by a centrifuge which separates the sugar crystals from the syrup. As a final step, these crystals are dried and cooled in a large container.]

#appraise(ta:8, cc:8, lr:8, gra:7.5)[生产链的还原很到位：种植 12 到 18 个月、人工或机械收割、压榨、石灰过滤、蒸发成糖浆、离心分离、最后干燥冷却，七步和图一一对得上，结尾也没漏掉成品是糖晶体。

结构上有个毛病：概述被并进了开头那句 There are seven steps involved...，没有独立成段。Task 1 的 overview 最好单起一段，用一两句讲清全程从田间甘蔗到糖晶体、大致分几段，这样考官一眼能看到。

语法和搭配上几处瑕疵：

- either manually or using machines → either manually or mechanically 或 by hand or by machine，前后才对称；
- After that, these sugar canes are then fed... → After that 和 then 重复，留一个；
- through which flows the raw juice → through which the raw juice flows，倒装读着别扭；
- in this step 反复出现 → 可省；
- end product → final product。

sugar-rich canes 用得好，可以保留。把概述独立出来、句子理顺，这篇就没什么硬伤了。]

==== 竹子制布流程

#prompt(src: "剑20-4")[
  The diagram below（@竹子制布流程）shows how fabric is manufactured from bamboo.

  Summarise the information by selecting and reporting the main features, and make comparisons where relevant.]

#figure(
  image("../images/竹纤维制布流程.png", width: 80%),
  supplement: [图],
  caption: [竹子制布流程])<竹子制布流程>

#resp[
The flow chart depicts the end-to-end process of how bamboo fabric is made, from plant to garment.

First, bamboo sprouts are planted in spring and grow to appropriate heights in autumn, when they are harvested and sent to the factory where they get cut into strips, stems and leaves. Next, these strips are crushed into a liquid pulp, from which long fibres are then filtered out and then softened by mixing them with water and amine oxide.

So far, the process is not too different from that of making paper. But what comes next departs from that impression and merges with the process of making silk. A machine extracts thin threads from the fibre mixture and spin them to make spindles of yarn, which are subsequently get woven into bolts of fabric. And from these fabric, all kinds of end product are made: T-shirts, socks, shorts, and so on.

Isn't it amazing that a seemingly useless bamboo plant, after going through this complex yet orderly pipeline, is transformed into the clothes we wear every day!]

#appraise(ta:7.5, cc:7.5, lr:8, gra:7.5)[讲竹子到成衣这一段很有画面感，纸浆、长纤维、纺纱、织布每一步都交代到了，Spring 种、Autumn 收这两个时间点也和图上一致。中间拿造纸和缫丝作类比，帮读者把流程分成两段理解，是个不错的写法。

最大的问题是缺一个概述。现在开头直接进 First，读到最后也没有一句站高一点的话说清全程从种竹子到成衣，这是 Task 1 的硬要求。补一段概述，哪怕只说 the process involves nine stages, from planting to the final garment，也能把分补回来。结尾用了反问和感叹号（Isn't it amazing...!），Task 1 是客观汇报，不要带这种主观抒情，删掉或换成一句平实收束即可。

语法和措辞上几处要改：

- end-to-end process of how ... is made → process of making ...，前者啰嗦；
- get cut into strips → are cut into strips；
- extracts ... and spin them → spins，主谓一致；
- which are subsequently get woven → are subsequently woven，are 和 get 留一个；
- from these fabric → from this fabric 或 these fabrics；
- end product → end products。

把概述补上、收尾改客观、动词一致理顺，分数能上一个台阶。]
