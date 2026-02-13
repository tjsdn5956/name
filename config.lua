cfg = {}
cfg["newbieid"] = 100 -- 고유번호 위로 몇번이 들어와야 뉴비가 풀리는 시점
cfg["updatetime"] = 120 -- 마지막 고번이 새로고침 되는 시간 (초)
cfg["refresh"] = 60000 -- 단위 MS
cfg["admin"] = "chatrules.gm" -- 이름표 까지 끌수있게 하는 권한



cfg["titleImg"] = {
    {image = "faction_land.png", group = "랜드머리위칭호"},
    {image = "faction_factory.png", group = "팩토리머리위칭호"},
    {image = "faction_legend.png", group = "레전드머리위칭호"},
    {image = "faction_blueblood.webp", group = "청혈머리위칭호"},
    -- {image = "faction_mafia.png", group = "마피아머리위칭호"},
    {image = "faction_bbiyak.webp", group = "힐링머리위칭호"},
    {image = "faction_coupang.webp", group = "쿠팡머리위칭호"},
    {image = "faction_police.webp", group = "경찰머리위칭호"},
    {image = "faction_rekcar.png", group = "신세계렉카머리위칭호"},
    {image = "faction_security.png", group = "보안국머리위칭호"},
    {image = "faction_bluemoon.png", group = "초월머리위칭호"},

    {image = "bbu.webp", group = "뿌님머리위칭호"}, --252
    {image = "youngjin.webp", group = "영진님머리위칭호"}, --58447
    {image = "jinyung.webp", group = "지녕님머리위칭호"}, --6974
    {image = "bandding.webp", group = "반띵님머리위칭호"}, --58302
    -- 추가
    {image = "ddolbuk.webp", group = "똘북님머리위칭호"}, --166
    {image = "taewoon.webp", group = "태운님머리위칭호"}, --995
    {image = "gyeowool.png", group = "겨울님머리위칭호"}, --114
    {image = "baekwoo.webp", group = "백우님머리위칭호"}, --900
    {image = "noeul.webp", group = "노을님머리위칭호"}, --274
    {image = "mining.webp", group = "민잉님머리위칭호"}, -- 62
    {image = "jeoungyoon.png", group = "정윤님머리위칭호"}, -- 59
    {image = "creater.png", group = "크리에이터머리위칭호"},
    {image = "giks.webp", group = "긱스님머리위칭호"}, -- 500
    {image = "tensi.webp", group = "텐시님머리위칭호"}, -- 107
    {image = "koil.webp", group = "코일님머리위칭호"}, -- 11111
    {image = "kimmingyo.webp", group = "김민교님머리위칭호"}, -- 171
    {image = "brin.webp", group = "브린님머리위칭호"}, -- 167
    {image = "embo.png", group = "엠보님머리위칭호"}, -- 909
    {image = "giss.webp", group = "기스님머리위칭호"}, -- 1004
    {image = "rugby.webp", group = "럭비님머리위칭호"}, -- 2323
    {image = "changchang.png", group = "창창님머리위칭호"}, -- 654
    {image = "ryu.webp", group = "류님머리위칭호"}, -- 170
    {image = "dujjing.png", group = "두찌잉님머리위칭호"}, -- 460
    {image = "amin.png", group = "아민님머리위칭호"}, -- 127
    {image = "bbulkup.webp", group = "벌컵님머리위칭호"}, -- 173
    {image = "mindlere.webp", group = "민들레님머리위칭호"}, -- 250
    {image = "geumhwa.png", group = "금화님머리위칭호"}, -- 152
    {image = "beomhwa.png", group = "범화님머리위칭호"}, -- 151
    {image = "marae.webp", group = "마래님머리위칭호"}, -- 137
    {image = "jjackbang.webp", group = "짝방님머리위칭호"}, -- 138
    {image = "hwaim.webp", group = "화임님머리위칭호"}, -- 350
    {image = "parkjay.webp", group = "박제이님머리위칭호"}, -- 172
    {image = "wolha.webp", group = "월하님머리위칭호"}, -- 456
    {image = "dogyeom.webp", group = "도겸님머리위칭호"}, -- 102
    {image = "chunja.webp", group = "춘자님머리위칭호"}, -- 567
    {image = "taepung.webp", group = "태풍님머리위칭호"}, -- 1577
    {image = "tess.png", group = "테스님머리위칭호"}, -- 488
    {image = "sakura.png", group = "사쿠라님머리위칭호"}, -- 49
    {image = "yul.webp", group = "율님머리위칭호"}, -- 141
    {image = "dojun.webp", group = "도준님머리위칭호"}, -- 320
    {image = "gangtaegong.webp", group = "강태공님머리위칭호"}, -- 174
    {image = "berry.png", group = "베리님머리위칭호"}, -- 505
    {image = "angji.webp", group = "앵지님머리위칭호"}, -- 272
    {image = "iseol.webp", group = "이설님머리위칭호"}, -- 108
    {image = "yumi.webp", group = "유미님머리위칭호"}, -- 107
    {image = "yumin.webp", group = "유민님머리위칭호"}, -- 8
    {image = "yeorm.webp", group = "여름님머리위칭호"}, -- 111
    {image = "mujang.png", group = "무장님머리위칭호"}, -- 100
    {image = "tiweol.png", group = "티월님머리위칭호"}, -- 109
    {image = "bbodaejang.webp", group = "가을님머리위칭호"}, -- 81
    {image = "sonyeo.webp", group = "소녀님머리위칭호"}, -- 528
    {image = "bbobbo.webp", group = "뽀뽀님머리위칭호"}, -- 77
    {image = "bboo.webp", group = "뽀오님머리위칭호"}, -- 383
    {image = "eve.webp", group = "이브님머리위칭호"}, -- 666
    {image = "dio.png", group = "디오님머리위칭호"}, -- 131
    {image = "koko.png", group = "코코님머리위칭호"}, -- 313
    {image = "abek.webp", group = "아베크님머리위칭호"}, -- 101
    {image = "hyundol.png", group = "현돌님머리위칭호"}, -- 20
    {image = "blue.png", group = "블루님머리위칭호"}, -- 91
    {image = "jiho.png", group = "지호님머리위칭호"}, -- 44
    {image = "godal.png", group = "고달님머리위칭호"}, -- 53
    {image = "aga.png", group = "아가님머리위칭호"}, -- 94
    {image = "one.png", group = "원님머리위칭호"}, -- 113
    {image = "gangbaekho.png", group = "강백호님머리위칭호"}, -- 969
    {image = "ring.png", group = "링님머리위칭호"}, -- 160
    {image = "koy.webp", group = "코이님머리위칭호"}, -- 119
    {image = "yongyong.webp", group = "용용님머리위칭호"}, -- 678
    {image = "ggumzzit.png", group = "꿈찢님머리위칭호"}, -- 815
    {image = "sei.webp", group = "세이님머리위칭호"}, -- 74
    {image = "supning.webp", group = "숩닝님머리위칭호"}, -- 89
    {image = "seosan.webp", group = "서산님머리위칭호"}, -- 5005
    {image = "taek.png", group = "택님머리위칭호"}, -- 99
    {image = "geumjjok.png", group = "금쪽님머리위칭호"}, -- 125
    {image = "heejung.png", group = "히정님머리위칭호"}, -- 555
    {image = "cherry.png", group = "체리님머리위칭호"}, -- 252
    {image = "dokyung.webp", group = "도경님머리위칭호"}, -- 678
    {image = "junyeok.png", group = "주녁님머리위칭호"}, -- 131
    {image = "danggeun.png", group = "당근님머리위칭호"}, -- 121
    {image = "jungchung.png", group = "정청님머리위칭호"}, -- 600
    {image = "show.webp", group = "쇼님머리위칭호"}, -- 3535
    {image = "junkyung.png", group = "준경님머리위칭호"}, -- 87
    {image = "poo.png", group = "푸님머리위칭호"}, -- 41
    {image = "samdasu.png", group = "삼다수님머리위칭호"}, -- 98
    {image = "jeongwoo.png", group = "정우님머리위칭호"}, -- 145
    {image = "zzao.webp", group = "짜오님머리위칭호"}, -- 93
    {image = "heukgom.png", group = "흑곰님머리위칭호"}, -- 222
    {image = "pping.png", group = "삥님머리위칭호"}, -- 83
    {image = "mayonejyujyu.webp", group = "마요네쥬쥬님머리위칭호"}, -- 81
    {image = "issn.png", group = "이슨님머리위칭호"}, -- 57
    {image = "hotsix.png", group = "핫식스님머리위칭호"}, -- 48
    {image = "eolbbang.png", group = "얼빵님머리위칭호"}, -- 999
    {image = "yohan.png", group = "요한님머리위칭호"}, -- 250
    {image = "jiwon.png", group = "사활지원님머리위칭호"}, -- 78
    {image = "malboro.png", group = "말보루님머리위칭호"}, -- 84
    {image = "leess.png", group = "이스님머리위칭호"}, -- 971
    {image = "hinggu.png", group = "힝구님머리위칭호"}, -- 161
    {image = "sonyun.png", group = "소년님머리위칭호"}, -- 67
    {image = "masterchef.png", group = "마스터셰프머리위칭호"}, -- 666 이브
    {image = "wonjang.png", group = "원장님머리위칭호"}, -- 61
    {image = "dajimbong.png", group = "다짐봉님머리위칭호"}, -- 800
    {image = "meong.png", group = "멍님머리위칭호"}, -- 114
    {image = "showme.png", group = "쇼메님머리위칭호"}, -- 72
    {image = "dalcom.png", group = "달콤님머리위칭호"}, -- 225
    {image = "yongggung.png", group = "용꿍님머리위칭호"}, -- 82
    {image = "donggeon.png", group = "동건님머리위칭호"}, -- 59
    {image = "bin.png", group = "빈님머리위칭호"}, -- 69
    {image = "byeorak.png", group = "벼락식혜님머리위칭호"}, -- 51
    {image = "aren.png", group = "아렌님머리위칭호"}, -- 24
    {image = "mumyeong.png", group = "무명님머리위칭호"}, -- 280
    {image = "dobi.png", group = "도비님머리위칭호"}, -- 151
    {image = "seole.webp", group = "설이님머리위칭호"}, -- 63
    {image = "seorin.png", group = "서린님머리위칭호"}, -- 46
    {image = "seongwoo.png", group = "성우님머리위칭호"}, -- 50
    {image = "mue.png", group = "뮤님머리위칭호"}, -- 71
    {image = "dobi.webp", group = "도비머리위칭호"}, -- 98(컫으로 닉변 151 헷갈리지 않기)
    {image = "honeyron.png", group = "허니론님머리위칭호"}, -- 40
    {image = "kanye.png", group = "칸예머리위칭호"}, -- 60
    {image = "bu.png", group = "부님머리위칭호"}, -- 47
    {image = "wooryoung.png", group = "우룡님머리위칭호"}, -- 56
    {image = "rinjaoming.png", group = "린쟈오밍님머리위칭호"}, -- 2233
    {image = "nayang.png", group = "나양님머리위칭호"}, -- 660
    {image = "ikjjun.png", group = "익쭌님머리위칭호"}, -- 53
    {image = "rosa.webp", group = "로사님머리위칭호"},
    {image = "wonwoo.png", group = "원우님머리위칭호"},
    {image = "bigbrother.png", group = "큰형님머리위칭호"},
    {image = "jomaru.png", group = "조마루님머리위칭호"},
    {image = "sinsang.png", group = "신상님머리위칭호"},
    {image = "banana.png", group = "바나나님머리위칭호"},
    {image = "bt.png", group = "비티님머리위칭호"},
    {image = "name.png", group = "네임님머리위칭호"},
    {image = "happy.webp", group = "긍정님머리위칭호"},
    {image = "daehyeob.png", group = "대협님머리위칭호"},
    {image = "bongnam.png", group = "봉남님머리위칭호"},
    {image = "yeonsang.png", group = "연상님머리위칭호"},
    {image = "dohak.png", group = "도학님머리위칭호"},
    {image = "subin.png", group = "수빈님머리위칭호"},
    {image = "munyang.png", group = "무냥님머리위칭호"},
    {image = "bam.webp", group = "밤님머리위칭호"},
    {image = "ssamji.png", group = "쌈지님머리위칭호"},
    {image = "daemawang.png", group = "대마왕님머리위칭호"},
    {image = "samryoung.webp", group = "삼룡님머리위칭호"},
    {image = "ddoddo.png", group = "또또님머리위칭호"},
    {image = "rinyu.png", group = "린유님머리위칭호"},
    {image = "seungun.webp", group = "승운님머리위칭호"},
    {image = "seolha.png", group = "설하님머리위칭호"},
    {image = "ori.png", group = "오리님머리위칭호"},
    {image = "gang.png", group = "강님머리위칭호"},
    {image = "rman.png", group = "르만님머리위칭호"},
    {image = "upkun.webp", group = "없쿤님머리위칭호"},
    {image = "jimin.png", group = "지민님머리위칭호"},
    {image = "wonjae.webp", group = "원재님머리위칭호"},
    {image = "oyoungtaek.png", group = "오영택님머리위칭호"},
    {image = "mino.png", group = "미노님머리위칭호"},
    {image = "summang.png", group = "섬망님머리위칭호"},
    {image = "balchimong.png", group = "발치몽님머리위칭호"},
    {image = "backsajang.png", group = "백사장님머리위칭호"},
    {image = "gyuseok.png", group = "규석님머리위칭호"},
    {image = "uwyu.png", group = "우유님머리위칭호"},
    {image = "yuko.png", group = "유코님머리위칭호"},
    {image = "sooya.webp", group = "수야님머리위칭호"},
    {image = "junghun.png", group = "정훈님머리위칭호"},
    {image = "chanlan.png", group = "찬란님머리위칭호"},
    {image = "chajajwo.png", group = "찾아줘님머리위칭호"},
    {image = "horror.png", group = "호러님머리위칭호"},
    {image = "kuri.png", group = "쿠리님머리위칭호"},
    {image = "hamsik.png", group = "햄식님머리위칭호"},
    {image = "yugi.png", group = "유기님머리위칭호"},
    {image = "sonminkyun.png", group = "손민균님머리위칭호"},
    {image = "taehwa.png", group = "태화님머리위칭호"},
    {image = "goeun.png", group = "고은님머리위칭호"},
    {image = "changyeon.png", group = "창연님머리위칭호"},
    {image = "byeolbit.png", group = "별빛님머리위칭호"},
    {image = "talgom.png", group = "탈곰님머리위칭호"},
    {image = "dawooni.png", group = "다우니님머리위칭호"},
    {image = "madongseok.png", group = "마동석님머리위칭호"},
    {image = "hina.png", group = "히나님머리위칭호"},
    {image = "member.png", group = "멤버"},
    {image = "silver.png", group = "실버"},
    {image = "gold.png", group = "골드"},
    {image = "ruby.png", group = "루비"},
    {image = "crystal.png", group = "크리스탈"},
    {image = "platinum.png", group = "플래티넘"},
    {image = "diamond.png", group = "다이아몬드"},
    {image = "legend.png", group = "레전드"},
    {image = "soulmate.png", group = "소울메이트"},
    {image = "ultimate.png", group = "얼티메이트"},
}

cfg["jobStyle"] = {
    ["cop.whitelisted"] = "#5d96ff",
    ["security.whitelisted"] = "#c7c5c5",
    ["ems.whitelisted"] = "#ff8080",
    ["mafia1.whitelisted"] = "#787878", -- 킹덤
    ["mafia2.whitelisted"] = "#5fe19a", -- 초월
    ["mafia3.whitelisted"] = "#f5f5f5", -- 청혈
    ["mafia4.whitelisted"] = "#c70000", -- 레전드
    ["company.whitelisted"] = "#bb70eb",
    ["yumi.whitelisted"] = "#ffd162",
    ["tow.whitelisted"] = "#68ffe4",
    ["ingameadmin.whitelisted"] = "#fa0707",
    ["pharmacy.whitelisted"] = "#e76ab0",
    ["clover.whitelisted"] = "#c49c80",
    ["staff.whitelisted"] = "#fffd7e",
    ["admin.grade1"] = "#b7eefa",
    ["event.whitelisted"] = "#b7eefa",
}

cfg["emojiJobType"] = {    
    ["☀️"] = {"chatrules.gm"},
    ["🌟"] = {"ingameadmin.whitelisted"},
    ["⭐"] = {"staff.whitelisted"},
    ["🐣"] = {"guide_whitelisted"},
    ["👮‍♂️"] = {"cop.whitelisted"},
    ["🕋"] = {"security.whitelisted"},
    ["🚒"] = {"ems.whitelisted"},
    ["👑"] = {"mafia1.whitelisted"},
    ["🐲"] = {"mafia2.whitelisted"},
    ["💧"] = {"mafia3.whitelisted"},
    ["⚔️"] = {"mafia4.whitelisted"},
    ["🚀"] = {"company.whitelisted"},
    ["🚧"] = {"tow.whitelisted"},
    ["🎡"] = {"yumi.whitelisted"},
    ["💊"] = {"pharmacy.whitelisted"},
    ["📦"] = {"clover.whitelisted"},
    ["크리에이터"] = {"event.whitelisted"},
}

cfg["emojiType"] = {
    -- ["💍"] = {107,10,686}, --긍정, 규석, 빠따
    -- ["💙"] = {1047,247},  -- 태식 , 연화
    -- ["❤️"] = {137,257}, -- 청혈 , 판큐
    -- ["🔥"] = {55,54}, -- 경밤 , 로사
    -- ["💩"] = {274,270}, -- 노을 , 죠리퐁
    -- ["💎"] = {123,131}, -- 쌈무, 무쌈
    -- ["📦"] = {1975,776}, -- 한검, 지아
    -- ["❄️"] = {1533,294}, -- 와사비, 나인
    -- ["🐰"] = {1522,3215}, -- 김하련, 이하련
    -- ["💋"] = {2304,2441}, -- 혀녕, 여니
    -- ["👒"] = {323,416}, -- 핑, 분홍
    -- ["🧸"] = {169,2332}, -- 시온, 혜주
    -- ["🤔"] = {188,556}, -- 신, 민혁
    -- ["🥴"] = {3095,4405}, -- 예스유현, 도우
    -- ["🍌"] = {18,5230,3353,1574}, -- 나나 , 한원우, 현돌, 비티
}


return cfg