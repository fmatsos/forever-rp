local _, FRP = ...

-- Traditional Chinese (zhTW), written for Taiwanese players: what one does with nobody there, and the small scenes.
-- Nobody is in these texts: no pronoun of address (no 你, no 您), nobody spoken to, nothing about somebody else.
-- Acts and manners are about the character alone; speech is a word said between one's teeth, and ends with its mark.

FRP.addLanguage("tw", {
    solo = {
        noble = {
            weather = {
                acts = {
                    { "抬手擋了擋落下的雨絲", "rain", nil, "hand" }, { "把濕透的衣襟攏了攏", "rain", nil, "hand" }, { "仰起臉任由雨水沿著兩頰滑落", "rain", nil, "head" },
                    { "伸手接住一片落雪", "snow", nil, "hand" }, { "拂去肩頭的積雪", "snow", nil, "hand" }, { "靜靜望著雪花落在袖口上", "snow", nil, "eyes" },
                    { "將衣領拉高至下巴", "cold", nil, "body" }, { "在原地輕輕跺腳取暖", "cold", nil, "body" }, { "把雙手攏進袖中", "cold", nil, "hand" },
                    { "以袖口拭去額上的汗", "hot", "selfundead", "hand" }, { "解開領口的鈕扣透氣", "hot", nil, "hand" }, { "抬手朝臉邊搧了搧熱氣", "hot", nil, "hand" },
                    { "用布巾蓋住口鼻擋住黃沙", "sand", nil, "face" }, { "撣去衣上的沙塵", "sand", nil, "hand" },
                },
                manners = {
                    { "微微皺眉", nil, nil, "face" }, { "屏息片刻", nil, "selfundead", "voice" }, { "呵出一口白氣", "cold", "selfundead", "cold" },
                    { "靜靜吸了一口氣", nil, "selfundead", "voice" }, { "用袖子擦去睫毛上的雪水", "snow", nil, "face" }, { "喘了口氣嗓子乾得發緊", "hot", "selfundead", "voice" },
                },
                speech = {
                    { "雨下得真不是時候。", "rain" }, { "這雪，下得沒完沒了。", "snow" }, { "冷到骨子裡了。", "cold" }, { "這熱氣蒸得人發昏。", "hot" },
                    { "沙子鑽進牙縫裡了。", "sand" }, { "天意如此，且隨它去吧。" },
                },
            },
            rest = {
                acts = {
                    { "在地上坐下背靠著行囊", nil, nil, "body" }, { "慢慢坐了下來伸直雙腿", nil, nil, "body" }, { "盤起腿把行囊擱在膝上", nil, nil, "body hand" },
                    { "雙手撐在身後仰坐於空地上", "outdoors", nil, "body" }, { "在街角的石板上坐下", "city", nil, "body" }, { "把行囊墊在身下屈膝坐下", nil, nil, "body" },
                    { "坐在行囊上雙手撐著膝頭", nil, nil, "hand body" }, { "垂下肩膀安靜地坐著", nil, nil, "body" }, { "在屋角的地板上端正坐下", "inn", nil, "body" },
                    { "理好衣襬席地而坐", nil, nil, "body" }, { "將雙腿伸直靠著行囊歇息", nil, nil, "body" }, { "解下水囊就地坐下歇息", nil, "mounted", "hand body" },
                },
                manners = {
                    { "長長地吐出一口氣", nil, "selfundead", "voice" }, { "揉了揉痠痛的膝蓋", nil, nil, "hand" }, { "閉目養了一會兒神", nil, nil, "eyes" },
                    { "把手套脫下擱在膝上", "gloves", nil, "hand" }, { "瞇眼迎著西斜的日光", "evening outdoors", nil, "eyes" }, { "把身子往行囊上靠了靠", nil, nil, "body" },
                },
                speech = {
                    { "總算能歇一會兒了。" }, { "走了這許久，雙腿總算得閒。" }, { "就這樣坐著，什麼也不想。" }, { "歇夠了再走。" },
                    { "難得沒人催。" }, { "夜風涼，坐久了會著涼。", "night outdoors" },
                },
            },
            look = {
                acts = {
                    { "環顧四周確定無人跟來", nil, nil, "eyes" }, { "緩緩轉過頭把四周看了一遍", nil, nil, "head eyes" }, { "抬眼望向遠方的天際", "outdoors", nil, "eyes" },
                    { "望向夜空中的星子", "night outdoors", "rain snow", "eyes" }, { "仰首端詳天色", "outdoors", nil, "eyes" }, { "佇立原地打量城中動靜", "city", nil, "eyes" },
                    { "目光掠過屋簷停在半空", "city", nil, "eyes" }, { "朝窗口望了一眼", "inn", nil, "eyes" }, { "慢慢環視這間屋子", "inn", nil, "eyes" },
                    { "側耳聽了聽四周的動靜", nil, nil, "head" }, { "收回目光又細看了一遍", nil, nil, "eyes" }, { "朝左右各看了一眼", nil, nil, "head eyes" },
                },
                manners = {
                    { "神色沉靜", nil, nil, "face" }, { "眼神平穩", nil, nil, "eyes" }, { "微微側過頭", nil, nil, "head" },
                    { "沉默不語", nil, nil, "voice", mute = true }, { "輕輕皺了下眉", nil, nil, "face" }, { "呼吸放得很慢", nil, "selfundead", "voice" },
                },
                speech = {
                    { "這地方，看著還算安穩。" }, { "風向好像變了。" }, { "眼下並無要緊之事。" }, { "夜裡的街道比白天安靜。", "night city" },
                    { "晨光正好，是趕路的時辰。", "morning outdoors", "rain snow sand" }, { "夜風涼，四下還算靜。", "night outdoors" },
                },
            },
            tend = {
                acts = {
                    { "緊了緊肩上的背帶", nil, nil, "hand" }, { "整理行囊裡的東西", nil, nil, "hand" }, { "把錢袋數過一遍又仔細收好", nil, nil, "hand" },
                    { "檢查衣服的縫線有沒有鬆脫", nil, nil, "hand eyes" }, { "拍掉衣襬上的塵土", nil, nil, "hand" }, { "重新打好包袱的結", nil, nil, "hand" },
                    { "清點乾糧與水", nil, nil, "hand" }, { "擦拭隨身的武器", "weapon", nil, "hand" }, { "抽出佩劍細細磨利", "sword", nil, "hand" },
                    { "把斗篷的扣子扣好", "cloak", nil, "hand" }, { "抖出靴中的碎石", "boots", "selftauren", "body" }, { "把盾牌的皮帶重新繫緊", "shield", nil, "hand" },
                },
                manners = {
                    { "反覆端詳", nil, nil, "eyes" }, { "低聲念念有詞", nil, nil, "voice" }, { "抿著嘴動作很仔細", nil, nil, "face" },
                    { "微微蹙眉", nil, nil, "face" }, { "喃喃算著數目", nil, nil, "voice" }, { "神情專注一絲不苟", nil, nil, "face" },
                },
                speech = {
                    { "還好，都在。" }, { "東西少了可不行。" }, { "這一趟不能再丟東西了。" }, { "收拾好了就走。" },
                    { "若有短缺，得空再補。" }, { "離開旅店前得把乾糧備足。", "inn" },
                },
            },
            think = {
                acts = {
                    { "望著腳下的影子出神", nil, nil, "eyes" }, { "垂下眼簾陷入沉思", nil, nil, "face" }, { "默默將目光投向遠方", "outdoors", nil, "eyes" },
                    { "站在窗邊出神", "inn", nil, "eyes" }, { "低頭沉吟了一會兒", nil, nil, "head" }, { "把思緒拉回到從前的某一天", nil, nil, "head" },
                    { "凝神思索接下來的路", nil, nil, "head" }, { "默想著某件舊事", nil, nil, "voice" }, { "對著虛空淺淺一笑", nil, nil, "face" },
                    { "抬頭望著天際久久不語", "outdoors", nil, "eyes" }, { "靜立出神忘了時辰", nil, nil, "eyes" }, { "在城中的喧鬧裡想著心事", "city", nil, "head" },
                },
                manners = {
                    { "神思悠遠", nil, nil, "face" }, { "眉頭微微一皺", nil, nil, "face" }, { "嘴角似笑非笑", nil, nil, "face" },
                    { "半晌無言", nil, nil, "voice", mute = true }, { "像是在回味什麼", nil, nil, "voice" }, { "輕輕吁出一團白霧", "cold", "selfundead", "cold" },
                },
                speech = {
                    { "有些事，還是不想了。" }, { "從前的事，就讓它過去吧。" }, { "想太多也沒用。" }, { "等想清楚了再說。" },
                    { "往事偶爾想想也好。" }, { "路還長，慢慢想。" },
                },
            },
        },
        rough = {
            weather = {
                acts = {
                    { "一把抹掉臉上的雨水", "rain", nil, "hand" }, { "縮起脖子擋住往領口灌的雨水", "rain", nil, "body" }, { "嘖了一聲拍掉肩上的雨珠", "rain", nil, "hand" },
                    { "使勁抖掉身上的雪", "snow", nil, "body" }, { "用手搓著凍僵的耳朵", "snow", nil, "hand" }, { "頂著風雪把頭埋低些", "snow", nil, "head" },
                    { "把手湊到嘴邊哈氣", "cold", "selfundead", "hand" }, { "聳起肩膀縮著脖子", "cold", nil, "body" }, { "在原地猛跺腳取暖", "cold", nil, "body" },
                    { "扯開領口猛搧了幾下風", "hot", nil, "hand" }, { "抹了把汗又抹一把", "hot", "selfundead", "hand" }, { "瞇著眼熱得齜牙咧嘴", "hot", nil, "eyes" },
                    { "用袖子遮住嘴把沙吐出來", "sand", nil, "face" }, { "揮開眼前的黃沙瞇起眼睛", "sand", nil, "eyes" },
                },
                manners = {
                    { "碎碎念著", nil, nil, "voice" }, { "嘴裡咕噥了一句", nil, nil, "voice" }, { "呼出一口白氣", "cold", "selfundead", "cold" },
                    { "臉色不太好看", nil, nil, "face" }, { "抖了抖身上的雪", "snow", nil, "body" }, { "熱得直喘", "hot", "selfundead", "hot" },
                },
                speech = {
                    { "這鬼天氣。", "rain" }, { "雨下這麼大，煩死了。", "rain" }, { "雪下這麼猛，是要埋人喔。", "snow" }, { "冷死人啦。", "cold" },
                    { "熱得快要冒煙了。", "hot" }, { "呸，滿嘴都是沙。", "sand" },
                },
            },
            rest = {
                acts = {
                    { "往地上一坐把行囊往身後一丟", nil, nil, "body" }, { "重重坐到地上震起一小團灰", nil, nil, "body" }, { "盤腿往地上一坐", nil, nil, "body" },
                    { "一屁股坐下把腿伸得直直的", nil, nil, "body" }, { "在街角的石板上一坐", "city", nil, "body" }, { "就著空地一坐先把土拍開", "outdoors", nil, "body" },
                    { "把背上的包袱往地上一扔便跟著坐下", nil, nil, "body hand" }, { "坐下來順手揉了揉膝蓋", nil, nil, "body hand" }, { "往屋角地板上一坐", "inn", nil, "body" },
                    { "坐到地上長嘆一聲", nil, nil, "body voice" }, { "蹲到一半乾脆坐到底", nil, nil, "body" }, { "懶洋洋地坐上行囊", nil, nil, "body" },
                },
                manners = {
                    { "嘖了一聲", nil, nil, "voice" }, { "捶了捶大腿", nil, nil, "hand" }, { "閉上眼睛", nil, nil, "eyes" },
                    { "把手套脫下來甩到一邊", "gloves", nil, "hand" }, { "讓夕陽晃得瞇起眼", "evening outdoors", nil, "face" }, { "嘴角往上一扯", nil, nil, "face" },
                },
                speech = {
                    { "呼，總算能喘口氣。" }, { "這兩條腿快報廢啦。" }, { "坐一下就走，不能賴。" }, { "累死人，天塌下來也先坐著。" },
                    { "有事等屁股坐熱再講。" }, { "大半夜坐地上，屁股都涼啦。", "night outdoors" },
                },
            },
            look = {
                acts = {
                    { "左右瞄一圈看有沒有尾巴", nil, nil, "eyes" }, { "把四周掃了一遍", nil, nil, "eyes head" }, { "瞇眼望向天邊", "outdoors", nil, "eyes" },
                    { "仰頭看看天色", "outdoors", nil, "head" }, { "抬頭瞧了瞧夜空", "night outdoors", "rain snow", "head" }, { "伸長脖子打量城裡的動靜", "city", nil, "head" },
                    { "扭頭往兩邊張望", "city", nil, "eyes" }, { "往窗外瞄了一眼", "inn", nil, "eyes" }, { "朝屋子角落掃了一圈", "inn", nil, "eyes" },
                    { "歪著腦袋聽了聽", nil, nil, "head" }, { "把耳朵豎起來聽了好一會兒", nil, nil, "head" }, { "站在原地東瞧西瞧", nil, nil, "head eyes" },
                },
                manners = {
                    { "咕噥著", nil, nil, "voice" }, { "眉頭皺成一團", nil, nil, "face" }, { "一臉不耐煩", nil, nil, "face" },
                    { "抽了抽鼻子", nil, nil, "face" }, { "低聲罵了一句", nil, nil, "voice" }, { "下巴一抬", nil, nil, "face" },
                },
                speech = {
                    { "沒什麼好看的。" }, { "安靜得很，正好。" }, { "嗯，沒啥不對勁。" }, { "夜深了，還是小心點。", "night" },
                    { "天亮啦，別賴著了。", "morning outdoors" }, { "外頭透透氣也不賴。", "outdoors" },
                },
            },
            tend = {
                acts = {
                    { "把背帶往上拉了拉", nil, nil, "hand" }, { "翻了翻行囊確認東西都在", nil, nil, "hand eyes" }, { "把錢袋揣回懷裡拍了兩下", nil, nil, "hand" },
                    { "摸摸衣服有沒有脫線", nil, nil, "hand eyes" }, { "把衣襬上的土拍掉", nil, nil, "hand" }, { "重新綁緊包袱", nil, nil, "hand" },
                    { "數了數乾糧和水袋", nil, nil, "hand eyes" }, { "抹抹武器看有沒有缺口", "weapon", nil, "hand eyes" }, { "抽出劍來拿磨刀石猛磨", "sword", nil, "hand" },
                    { "把斗篷抖了抖拍掉上面的草屑", "cloak", nil, "hand" }, { "把靴帶繫緊狠狠踩了兩下", "boots", "selftauren", "body" }, { "把盾牌的帶子緊了緊", "shield", nil, "hand" },
                },
                manners = {
                    { "邊翻邊念", nil, nil, "voice" }, { "沒好氣地哼了一聲", nil, nil, "voice" }, { "手忙嘴也不閒", nil, nil, "voice" },
                    { "皺著眉頭檢查", nil, nil, "face" }, { "鼻子裡哼了一聲", nil, nil, "face" }, { "嘴裡不乾不淨地", nil, nil, "voice" },
                },
                speech = {
                    { "還好，沒少。" }, { "行，這下放心了。" }, { "東西丟了可找不回來。" }, { "收好，別再掉了。" },
                    { "住店歸住店，乾糧還是得省。", "inn" }, { "能用就行，講究什麼。" },
                },
            },
            think = {
                acts = {
                    { "盯著腳邊的影子發呆", nil, nil, "eyes" }, { "杵在原地一動也不動", nil, nil, "body" }, { "望著遠處沒吭聲", "outdoors", nil, "eyes" },
                    { "抬頭看著天想到出神", "outdoors", nil, "head" }, { "低著頭在地上蹭來蹭去", nil, nil, "body" }, { "抓抓頭想不出個所以然", nil, nil, "hand" },
                    { "一個人愣了好一陣子", nil, nil, "eyes" }, { "把思緒往回拉了拉", nil, nil, "head" }, { "心裡轉著一件舊事", nil, nil, "head" },
                    { "抿著嘴把話吞回去", nil, nil, "face" }, { "一個人對著空氣發呆", nil, nil, "eyes" }, { "在城裡的喧鬧聲中走神", "city", nil, "head" },
                },
                manners = {
                    { "嘴角往下一撇", nil, nil, "face" }, { "啐了一口", nil, nil, "voice" }, { "嘆了口氣", nil, nil, "voice" },
                    { "熱得扯了扯領口", "hot", nil, "hand hot" }, { "吸了吸鼻子", "cold", "selfundead", "cold" }, { "眼神有點飄", nil, nil, "eyes" },
                },
                speech = {
                    { "想那些幹嘛啦。" }, { "過去就過去了。" }, { "想破頭也沒用。" }, { "算了，不想了。" },
                    { "舊事就別提了。" }, { "走一步算一步。" },
                },
            },
        },
        mysterious = {
            weather = {
                acts = {
                    { "任雨水沖淡自己的氣息", "rain", nil, "body" }, { "立在雨幕裡身影模糊了幾分", "rain", nil, "body" }, { "低頭看著水窪裡的倒影", "rain", nil, "eyes" },
                    { "看著落雪一點點蓋住足跡", "snow", nil, "eyes" }, { "伸手接一片雪看它化得多快", "snow", nil, "hand" }, { "立在雪中靜得像不曾來過", "snow", nil, "body" },
                    { "衣領拉高遮住半張臉", "cold", nil, "face" }, { "把手藏進袖中指尖發白", "cold", nil, "hand" }, { "任寒意爬上腳踝仍不動聲色", "cold", nil, "body" },
                    { "垂手不動靜等熱浪過去", "hot", nil, "body" }, { "拉鬆衣領讓熱氣散去", "hot", nil, "eyes" }, { "不緊不慢地拭去額上的汗", "hot", "selfundead", "hand" },
                    { "把臉轉向風來的方向盡量少吸進沙", "sand", nil, "face" }, { "抖去袖中的沙不發出一點聲響", "sand", nil, "body" },
                },
                manners = {
                    { "嘴角微微一動", nil, nil, "face" }, { "半闔著眼", nil, nil, "eyes" }, { "看著呵出的白氣散去", "cold", "selfundead", "cold" },
                    { "一言不發", nil, nil, "voice", mute = true }, { "任汗水滑進眼角也不擦", "hot", "selfundead", "face" }, { "抬眼若有所思", nil, nil, "eyes" },
                },
                speech = {
                    { "雨停的時候，有些人也該出現了。", "rain" }, { "雪把有些事蓋住了，只是暫時的。", "snow" }, { "冷是最誠實的，它不會騙人。", "cold" },
                    { "熱浪裡的影子，比本人慢半拍。", "hot" }, { "沙子會替人保守秘密。", "sand" }, { "天氣如此，倒是說話的好時候。" },
                },
            },
            rest = {
                acts = {
                    { "在地上坐下背對著來路", nil, nil, "body" }, { "靠著行囊坐下目光留在遠處", "outdoors", nil, "body" }, { "把影子收在腳下就地坐定", nil, nil, "body" },
                    { "坐在行囊上手指輕輕敲著膝頭", nil, nil, "body hand" }, { "把身子放低安靜地坐在地上", nil, nil, "body" }, { "席地而坐面向天色暗下的那一邊", "evening outdoors", nil, "body" },
                    { "揀了街角的暗處坐下", "city", nil, "body" }, { "在屋內最暗的一角席地坐下", "inn", nil, "body" }, { "坐下來盯著自己的影子", nil, nil, "body eyes" },
                    { "屈起腿把下巴擱在膝上", nil, nil, "body head" }, { "把行囊推到身前然後坐穩", nil, nil, "body hand" }, { "緩緩坐下一點聲響也沒有", nil, nil, "body" },
                },
                manners = {
                    { "嘴角一動卻不作聲", nil, nil, "face", mute = true }, { "把話藏在唇邊", nil, nil, "voice" }, { "半瞇著眼像在打盹", nil, nil, "eyes" },
                    { "像是在聽什麼", nil, nil, "head" }, { "望著自己被夕陽拉長的影子", "evening outdoors", nil, "eyes" }, { "呼吸慢了下來", nil, "selfundead", "voice" },
                },
                speech = {
                    { "坐著，就什麼都不必解釋了。" }, { "有些地方，坐下才聽得清。" }, { "慢慢來，影子跟得上。" }, { "歇一會兒，別讓人看出什麼。" },
                    { "夜裡坐在外頭，最適合想事情。", "night outdoors" }, { "風從背後來，不必回頭。" },
                },
            },
            look = {
                acts = {
                    { "目光繞了一圈不在任何地方停留", nil, nil, "eyes" }, { "把視線慢慢移向暗處", nil, nil, "eyes" }, { "側過頭聽著身後的動靜", nil, nil, "head" },
                    { "垂著眼掃過腳下的泥土", "outdoors", nil, "eyes" }, { "抬眼望向遠方的天際線", "outdoors", nil, "eyes" }, { "仰頭看星像在讀一封信", "night outdoors", "rain snow", "head" },
                    { "把身形隱在暗處", "city", nil, "body" }, { "抬眼掃過高處的窗", "city", nil, "head" }, { "朝窗口的方向看了一眼", "inn", nil, "eyes" },
                    { "把屋裡的每個角落都看過一遍", "inn", nil, "eyes" }, { "微微偏頭細聽四周的響動", nil, nil, "head" }, { "頭也不轉只用餘光打量", nil, nil, "eyes" },
                },
                manners = {
                    { "神色莫測", nil, nil, "face" }, { "眼裡有一閃而過的光", nil, nil, "eyes" }, { "把臉偏向暗處", nil, nil, "head" },
                    { "唇邊不漏半個字", nil, nil, "voice", mute = true }, { "像在數著什麼", nil, nil, "voice" }, { "輕輕皺眉又很快鬆開", nil, nil, "face" },
                },
                speech = {
                    { "有些事，看見了也當沒看見。" }, { "一切都在該在的地方。" }, { "走慢些，反倒看得清楚。" }, { "夜還長，不急。", "night" }, { "日頭底下，影子最誠實。", "day outdoors", "rain snow sand" },
                    { "早晨的風，總是帶著消息。", "morning outdoors" }, { "這屋子的牆，不會替人保密。", "inn" },
                },
            },
            tend = {
                acts = {
                    { "把背包的帶子重新扣好", nil, nil, "hand" }, { "把錢袋藏到最裡層", nil, nil, "hand" }, { "拉了拉衣服的接縫確認它還牢固", nil, nil, "hand eyes" },
                    { "摸了摸行囊的暗袋什麼也沒拿出來", nil, nil, "hand" }, { "把乾糧收進袋子深處", nil, nil, "hand" }, { "用布條把水袋纏緊", nil, nil, "hand" },
                    { "點了點身上的東西數目一樣不少", nil, nil, "hand eyes" }, { "用指腹摩挲兵器的握柄", "weapon", nil, "hand" }, { "把劍插回鞘中動作很輕", "sword", nil, "hand" },
                    { "把斗篷的扣子悄悄扣緊", "cloak", nil, "hand" }, { "低頭把靴子裡的沙子抖出來", "boots", "selftauren", "body" }, { "拿布擦著盾牌的邊緣", "shield", nil, "hand" },
                },
                manners = {
                    { "神色不動", nil, nil, "face" }, { "眼睛沒離開過手上的活", nil, nil, "eyes" }, { "低聲自語像在對誰交代", nil, nil, "voice" },
                    { "輕輕哼了一聲", nil, nil, "voice" }, { "手上幾乎不發出聲響", nil, nil, "body" }, { "眉梢微微動了動", nil, nil, "face" },
                },
                speech = {
                    { "東西都在，這就夠了。" }, { "有些東西，不必讓人知道。" }, { "少了哪一件，路就得重算。" }, { "收好，別讓它見光。" },
                    { "糧食的數目，只有我知道。" }, { "該藏的地方，都藏好了。" },
                },
            },
            think = {
                acts = {
                    { "望著影子出神一句話都不想說", nil, nil, "eyes" }, { "垂著眼在心裡翻過一頁舊事", nil, nil, "eyes" }, { "把目光投向很遠的地方", "outdoors", nil, "eyes" },
                    { "停在原地像在等某個回音", nil, nil, "body" }, { "用指尖輕輕點著下巴若有所思", nil, nil, "hand" }, { "對著虛空揚了揚眉", nil, nil, "face" },
                    { "在夜色裡想著一件不能說的事", "night outdoors", nil, "head" }, { "抬起頭望著屋頂的陰影", "inn", nil, "head" }, { "在城裡的人聲中走神", "city", nil, "head" },
                    { "用指尖在掌心畫了個記號又抹去", nil, nil, "hand" }, { "默默把某個名字在心裡轉了一圈", nil, nil, "head" }, { "像在回想一扇關上的門", nil, nil, "eyes" },
                },
                manners = {
                    { "神色淡淡的", nil, nil, "face" }, { "久久不出聲", nil, nil, "voice", mute = true }, { "眼底閃過一絲沒人懂的情緒", nil, nil, "eyes" },
                    { "微微點頭像在同意什麼", nil, nil, "head" }, { "呼出的白霧遮了半張臉", "cold", "selfundead", "cold" }, { "長長地吸了口氣", nil, "selfundead", "voice" },
                },
                speech = {
                    { "有些念頭，還是留著好。" }, { "往事不必翻出來。" }, { "想通的事，不必說出口。" }, { "時候未到。" },
                    { "一個人想事情，最安靜。" }, { "答案自己會找上門。" },
                },
            },
        },
        jovial = {
            weather = {
                acts = {
                    { "甩著灌滿雨水的袖子玩", "rain", nil, "hand" }, { "被雨淋成落湯雞還有心情笑", "rain", nil, "face" }, { "原地蹦了一下濺起一圈水花", "rain", "selftauren", "body" },
                    { "抓起一把雪捏成圓滾滾的一團", "snow", nil, "hand" }, { "被鼻尖上的雪花癢得直打噴嚏", "snow", "selfundead", "face" }, { "在雪上蓋了個腳印端詳得很得意", "snow", nil, "body" },
                    { "搓著手把自己抱成一團", "cold", nil, "hand body" }, { "凍得牙齒打顫還要哼歌", "cold", "selfundead", "voice" }, { "原地蹦個不停取暖", "cold", "selftauren", "body" },
                    { "熱得把袖子一路捲到肩膀", "hot", nil, "hand body" }, { "熱得吐著舌頭直哈氣", "hot", "selfundead", "body" }, { "拿手當扇子搧個不停", "hot", nil, "hand" },
                    { "張嘴吃進一口沙連呸好幾聲", "sand", nil, "face voice" }, { "抖著滿身沙活像剛出土的寶貝", "sand", nil, "body" },
                },
                manners = {
                    { "樂呵呵地", nil, nil, "face" }, { "自顧自地打趣", nil, nil, "voice" }, { "對著自己呵出的白氣傻笑", "cold", "selfundead", "cold" },
                    { "裝模作樣地清清嗓子", nil, nil, "voice" }, { "頂著一頭雪花傻笑", "snow", nil, "face" }, { "熱得連笑都有氣無力", "hot", nil, "hot" },
                },
                speech = {
                    { "這雨喔，連耳朵裡面都要洗。", "rain" }, { "下雪啦，雪人兄，你等著。", "snow" }, { "冷得連笑話都凍住了。", "cold" },
                    { "熱得我想把自己塞進水桶裡。", "hot" }, { "沙子跟我的嘴很有緣分。", "sand" }, { "天氣不好，心情可以好。" },
                },
            },
            rest = {
                acts = {
                    { "一屁股坐下還彈了一下", nil, nil, "body" }, { "往地上一坐兩腿大大攤開", nil, nil, "body" }, { "拍鬆行囊當墊子坐了上去", nil, nil, "body hand" },
                    { "往地上一坐顯得心滿意足", nil, nil, "body" }, { "坐下來慰勞似地揉揉兩條腿", nil, nil, "body hand" }, { "在空地上挑了半天才坐下", "outdoors", nil, "body" },
                    { "在街角的石板上一屁股坐下", "city", nil, "body" }, { "往旅店地板上大方一坐", "inn", nil, "body" }, { "撲通一聲坐到地上", nil, nil, "body voice" },
                    { "坐下時誇張地哎喲了一聲", nil, nil, "body" }, { "往行囊上一坐差點滑下來", nil, nil, "body" }, { "坐穩了仰頭研究天色", "outdoors", nil, "eyes" },
                },
                manners = {
                    { "嘿嘿笑著", nil, nil, "face" }, { "哼起不成調的小曲", nil, nil, "voice" }, { "伸了個大大的懶腰", nil, nil, "body" },
                    { "拍了拍肚皮", nil, nil, "hand" }, { "被夕陽晃得瞇起眼", "evening outdoors", nil, "eyes" }, { "抖著腳打拍子", nil, nil, "body" },
                },
                speech = {
                    { "坐著最舒服，誰都別吵我。" }, { "兩條腿，放你們假。" }, { "再坐一下下就好。" }, { "大地兄，好久不見。" },
                    { "屁股說它想在這裡定居。" }, { "半夜坐外頭，屁股涼得很提神。", "night outdoors" },
                },
            },
            look = {
                acts = {
                    { "左看右看想找點樂子", nil, nil, "eyes" }, { "伸著脖子四處張望", nil, nil, "head eyes" }, { "把脖子扭得喀喀響", nil, nil, "head" },
                    { "抬頭看看天順便低頭看看自己的鞋", "outdoors", "selftauren", "head" }, { "手遮在眉上望著天邊吹口哨", "outdoors", nil, "eyes voice" },
                    { "仰頭找了找星星找到幾顆就滿足了", "night outdoors", "rain snow", "head" }, { "原地轉一圈把城裡打量個夠", "city", nil, "body" },
                    { "伸長了脖子想看得遠一點", "city", nil, "head" }, { "朝窗外探頭又縮回來", "inn", nil, "head" },
                    { "把整間屋子看了一遍還點了點頭", "inn", nil, "eyes head" }, { "低頭確認一下自己還在", nil, nil, "body" }, { "煞有介事地左右查看", nil, nil, "head eyes" },
                },
                manners = {
                    { "嘿嘿一笑", nil, nil, "face" }, { "眨了眨眼自己也覺得好笑", nil, nil, "eyes" }, { "自言自語了一句", nil, nil, "voice" },
                    { "捂著嘴偷笑", nil, nil, "face" }, { "哼了一聲又像是在笑", nil, nil, "voice" }, { "擠眉弄眼的", nil, nil, "face" },
                },
                speech = {
                    { "沒事沒事，天下太平。" }, { "眼睛啊，辛苦你啦。" }, { "這地方不錯，我先記下來。" }, { "星星這麼多，數錯也沒人抓。", "night outdoors" },
                    { "早晨的風，吹得我清醒多了。", "morning outdoors" }, { "旅店裡真好，連發呆都舒服。", "inn" },
                },
            },
            tend = {
                acts = {
                    { "拉緊背帶順便扭兩下", nil, nil, "hand body" }, { "拍拍行囊確定它還在", nil, nil, "hand" }, { "掂掂錢袋聽個響", nil, nil, "hand eyes" },
                    { "逮到一根線頭扯了下來", nil, nil, "hand" }, { "拍著衣服上的灰卻越拍越多", nil, nil, "hand" }, { "把包袱打成一個誰也解不開的結", nil, nil, "hand" },
                    { "把乾糧點了一遍手指頭都數累了", nil, nil, "hand eyes" }, { "拿武器威風地比劃兩下", "weapon", nil, "hand" }, { "把劍擦得能照出自己的臉", "sword", nil, "hand face" },
                    { "抖抖斗篷抖出一把草屑", "cloak", nil, "hand" }, { "把靴子倒過來敲敲掉出一粒石子", "boots", "selftauren", "body" }, { "拍拍盾牌像在誇獎老搭檔", "shield", nil, "hand" },
                },
                manners = {
                    { "越弄越起勁", nil, nil, "face" }, { "念念有詞又自己笑了", nil, nil, "voice" }, { "哼著歌手腳不停", nil, nil, "voice" },
                    { "一本正經地", nil, nil, "face" }, { "眼睛一亮像是找到寶了", nil, nil, "eyes" }, { "嘆了口氣然後又笑了", nil, nil, "face" },
                },
                speech = {
                    { "很好，一樣都沒少，我好厲害。" }, { "東西都在，我也在，皆大歡喜。" }, { "錢袋啊，你可別離家出走。" }, { "乾糧夠吃，我還能吃半個。" },
                    { "齊了，可以放心亂跑啦。" }, { "這點家當，可是我的寶貝。" },
                },
            },
            think = {
                acts = {
                    { "盯著自己的影子發呆影子也不理人", nil, nil, "eyes" }, { "抓抓頭想不出要想什麼", nil, nil, "hand" }, { "望著天邊想著想著就飄走了", "outdoors", nil, "eyes" },
                    { "腦袋放空嘴角還掛著笑", nil, nil, "face" }, { "撥弄著地上的小石子", nil, nil, "body" }, { "搖頭晃腦讓心思到處亂飛", nil, nil, "body" },
                    { "想著一件好笑的舊事自己先笑了", nil, nil, "face" }, { "扳著手指理思緒越理越亂", nil, nil, "head" }, { "抬頭看著天覺得天也在想事情", "outdoors", nil, "head" },
                    { "杵在城裡忘了自己要幹嘛", "city", nil, "head" }, { "在屋裡站著發呆忘了正事", "inn", nil, "body" }, { "低頭嘆了口氣又自己笑出來", nil, nil, "face" },
                },
                manners = {
                    { "眨了眨眼睛", nil, nil, "eyes" }, { "嘴裡無意識地哼著", nil, nil, "voice" }, { "表情很傻但很快樂", nil, nil, "face" },
                    { "撇撇嘴自己覺得好笑", nil, nil, "face" }, { "吸了吸鼻子又笑了", "cold", "selfundead", "cold" }, { "發了一會兒呆還點點頭", nil, nil, "head" },
                },
                speech = {
                    { "想不出來，就別想了。" }, { "這腦袋今天不太想工作。" }, { "想那麼多幹嘛，吃飯要緊。" }, { "我可沒在想什麼，別誤會。" },
                    { "發呆也是很忙的。" }, { "讓我再發一會兒呆。" },
                },
            },
        },
    },
    scenes = {
        halt = {
            noble = {
                { { "停下腳步，在地上緩緩坐下。" }, { "放下行囊，席地坐穩。" }, { "趁著夜色，停下來就地坐下。", "night" } },
                { { "閉目聽了片刻風聲，覺得舒暢。" }, { "伸直雙腿，任由身子慢慢鬆下來。" }, { "覺得晨間這般清閒實在難得，心中一片寧靜。", "morning" } },
                { { "稍稍歇夠了，便起身重新背起行囊上路。" }, { "拍了拍衣襬，起身往前走去。" }, { "趁著晨光正好，起身繼續趕路。", "morning", "rain snow sand" } },
            },
            rough = {
                { { "走到一半不走了，一屁股坐到地上。" }, { "把行囊往地上一丟，跟著坐下喘口氣。" }, { "冷得直縮脖子，可是腿更要緊，還是先坐下。", "cold" } },
                { { "瞇著眼哼了一聲，這下舒服多了。" }, { "把腿伸直揉揉腳踝，嘴角往上翹。" }, { "熱得要命，坐著搧風總比趕路強。", "hot" } },
                { { "歇夠啦，拍拍屁股起身走人。" }, { "一把抓起行囊，站起來喊聲「走嘍」，又上路了。" }, { "爬起來把背上的傢伙扶正，繼續趕路。" } },
            },
            mysterious = {
                { { "在半途停下，和影子一起坐了下來。" }, { "坐下來，把行囊擱在身側。" }, { "夜色裡，一聲不響地坐下了。", "night" } },
                { { "望著遠處出神，什麼也不想說。" }, { "任風從背後吹過，不去聽它帶來什麼。" }, { "半闔著眼，任時間慢慢流過去。" } },
                { { "起身時不發一點聲響，轉眼已在路上。" }, { "把行囊重新背好，一步一步離開。" }, { "抖落肩上的雪，起身走遠，只留下腳印。", "snow" } },
            },
            jovial = {
                { { "腿先抗議了，只好就地一坐。" }, { "放下行囊，屁股一沾地就不想起來了。" }, { "趁著太陽下山，一屁股坐下來看天。", "evening" } },
                { { "哼起不成調的歌，自己聽得很開心。" }, { "伸了個大懶腰，舒服得哎喲一聲。" }, { "盯著自己的手指研究半天，越看越有意思。" } },
                { { "笑著說：「好啦，腿還能用。」隨即起身上路。" }, { "拍拍屁股站起來，一邊嘀咕一邊背起行囊走了。" }, { "跳起來背上行囊，哼著歌往前走了。" } },
            },
        },
        hearthside = {
            noble = {
                { { "在桌邊坐下，把行囊擱在腳邊。" }, { "拉過椅子，慢慢坐穩。" }, { "在旅店一隅落座，輕輕舒了口氣。", "inn" } },
                { { "向店家要了一杯麥酒，靜靜獨酌。" }, { "闔上雙眼，聽著屋裡的聲響出神。" }, { "在這夜裡細細回想一路見聞，不覺時光流逝。", "night" } },
                { { "起身理了理衣襬，今晚便到此為止。" }, { "拿起行囊，回房歇息去了。" }, { "趁夜未深，起身離席，早早安歇。", "evening" } },
            },
            rough = {
                { { "往凳子上一坐，把行囊踢到腳邊。" }, { "拉過板凳坐下，屁股一黏上去就不想起來。" }, { "找了個角落，一屁股坐進去。", "inn" } },
                { { "叫了杯麥酒灌下一大口，嘖了一聲。" }, { "兩腳一伸，瞇著眼舒舒服服地發呆。" }, { "瞧瞧外頭黑漆漆的，屋裡暖烘烘的，爽。", "night" } },
                { { "伸個懶腰站起來，睡覺去。" }, { "起身扛起行囊，嘴裡哼著小調回房去。" }, { "打了個大呵欠，今天就混到這裡。", nil, "selfundead" } },
            },
            mysterious = {
                { { "在不起眼的位子坐下，背對著燈火。" }, { "坐下後把行囊擱在腳邊，手指輕敲桌面。" }, { "挑了燈火照不到的位子坐下。", "night" } },
                { { "要了一杯酒，慢慢端詳。" }, { "垂著眼，任心思慢慢轉了一圈。" }, { "指尖繞著桌上的木紋走，像在讀一張舊地圖。" } },
                { { "起身把椅子推回原位，像沒人坐過一樣。" }, { "什麼也沒說，拎起行囊沒入樓梯的暗處。" }, { "把今晚的事就此打住，剩下的留給夜色。" } },
            },
            jovial = {
                { { "一屁股坐下，椅子吱呀叫了一聲。" }, { "把行囊往桌底一塞，嘿嘿笑著坐下。" }, { "找了張最舒服的椅子，打算賴著不走。", "inn" } },
                { { "點了一杯麥酒，喝得鼻尖上全是泡沫。" }, { "翹起椅腳晃啊晃，差點往後翻過去。" }, { "跟桌上的燭火大眼瞪小眼，比誰先眨眼。" } },
                { { "鄭重宣布：「今晚到此為止！」然後回房睡覺。" }, { "伸個大懶腰，拖著行囊找床去了。" }, { "起身跟椅子道了聲晚安，上樓睡大覺。" } },
            },
        },
        drink = {
            noble = {
                { { "向{target}欠身致意，說道：「可否賞光，共飲一杯？」" }, { "朝{target}舉起酒杯，說道：「這一杯，我敬您。」" }, { "向初次見面的{target}說道：「相逢即是有緣，容我請您一杯。」", "stranger" } },
                { { "舉杯與{target}輕輕相碰，杯沿發出清脆的聲響。" }, { "淺飲一口，讓酒液暖過喉嚨。" }, { "細細品味杯中酒，只覺醇厚回甘。" } },
                { { "把杯子輕輕放回桌上，說道：「此刻甚是愉快。」" }, { "放下酒杯，說道：「淺酌即可，就此作罷。」" }, { "放下杯子起身，向{target}道了聲晚安。", "night" } },
            },
            rough = {
                { { "朝{target}一抬下巴：「坐啦，我請。」" }, { "拍拍桌子招呼{target}：「來，陪我喝兩杯。」" }, { "舉起杯子衝著{target}喊：「面生喔，喝一杯？」", "stranger" } },
                { { "舉杯朝{target}的杯子一撞，咚的一聲。" }, { "仰頭灌下一大口，喉嚨燒得真爽。" }, { "抹掉沾在鬍子上的酒沫，接著喝。", "beard" } },
                { { "把杯子往桌上一墩：「痛快！」" }, { "放下杯子抹抹嘴：「行啦，喝夠了。」" }, { "把空杯往桌上一放：「改天再喝，先走一步。」" } },
            },
            mysterious = {
                { { "不動聲色地朝{target}舉了舉杯。" }, { "把另一只杯子往{target}面前推了一寸。" }, { "朝{target}身旁的空位點點頭：「坐下，酒比話多。」" } },
                { { "讓兩隻杯緣相碰，聲音輕得幾乎聽不見。" }, { "慢慢抿了一口，讓滋味在舌尖停留。" }, { "就著夜色淺嘗一口，後勁不小，卻不說破。", "night" } },
                { { "把杯子放回桌上，目光也收了回來。" }, { "放下杯子，在桌上留下幾枚錢幣。" }, { "扣下杯子：「今天的話，說到這裡就好。」" } },
            },
            jovial = {
                { { "朝{target}猛揮手：「嘿，來一杯，我請！」" }, { "拍著胸脯對{target}說：「喝酒這種事，算我的！」" }, { "端著兩隻杯子湊向{target}：「不認識？喝完就認識啦！」", "stranger" } },
                { { "舉杯跟{target}咚地一碰，酒灑了一半。" }, { "仰頭就灌，嗆得直咳嗽。" }, { "喝了一大口，頂著滿嘴泡沫傻笑。" } },
                { { "把杯子倒扣在桌上：「好啦，今天喝到這裡！」" }, { "放下杯子拍拍肚皮：「再喝就要用滾的回去了。」" }, { "擱下杯子起身，朝{target}比了個大拇指。" } },
            },
        },
        parting = {
            noble = {
                { { "向{target}說道：「相聚有時，就此別過吧。」" }, { "把行囊背上肩，對{target}說道：「我該上路了。」" }, { "輕聲向{target}說道：「同行至此，容我告辭。」", "companion" } },
                { { "誠心祝願：「願您一路平安，前路順遂。」" }, { "感慨道：「此番相會，十分難得。」" }, { "許下心願：「盼有朝一日，能再與您並肩同行。」", "companion" } },
                { { "朝{target}揮了揮手，便轉身離去。" }, { "頷首作別，身影漸漸消失在路的盡頭。" }, { "最後回頭望了一眼，才邁步離開。" } },
            },
            rough = {
                { { "拍拍{target}的肩：「我該走啦。」", nil, "mounted outofreach" }, { "把背上的包袱往上一提：「走了走了。」" }, { "朝{target}一點頭：「就到這啦，我得上路了。」" } },
                { { "丟下一句：「路上機靈點，別讓我擔心。」" }, { "忍不住笑出來：「跟你走這一段，還真過癮。」", "companion" }, { "撂下話來：「下回碰頭，酒我請。」" } },
                { { "一抬手朝{target}揮了兩下，轉身就走。" }, { "走出幾步又回頭吼了聲「保重」，這才走遠。" }, { "扛起行囊，頭也不回地走遠了。" } },
            },
            mysterious = {
                { { "向{target}說道：「有些路，得各自去走。」" }, { "把手攏進袖子裡：「時候到了。」" }, { "低聲向{target}道別：「影子要分岔了。」", "companion" } },
                { { "留下一句：「願風只把好消息帶給你。」" }, { "淡淡地說：「方才的事，風知道就夠了。」" }, { "壓低聲音：「有些話不必說，我記得就好。」", "companion" } },
                { { "轉過身，影子先一步離開。" }, { "朝{target}微微一抬手，便隱入暗處，不再回頭。" }, { "揮了揮手，一聲不響地走了。" } },
            },
            jovial = {
                { { "誇張地嘆氣：「哎呀，我得先溜啦。」" }, { "拍拍{target}的肩咧嘴一笑：「該走嘍！」", nil, "mounted outofreach" }, { "背好行囊朝{target}喊：「再見啦，別太想我！」" } },
                { { "笑嘻嘻地說：「祝你天天撿到好天氣！」" }, { "掰著手指說：「這一路的糗事，夠我笑好幾天啦。」", "companion" }, { "擠擠眼說：「下回碰上，記得請我喝一杯。」" } },
                { { "轉身揮了揮手，一蹦一跳地走了。", nil, "selftauren" }, { "走了幾步還不忘回頭扮個鬼臉，這才走遠。" }, { "朝{target}比了個大拇指，然後溜得飛快。" } },
            },
        },
    },
})
