# teamai 鍥㈤槦 AI 璧勬簮浠撳簱

杩欎釜浠撳簱鏄洟闃熺殑 **AI 璧勬簮浜嬪疄婧愶紙main 鍒嗘敮锛?*锛氭垚鍛樼敤 Claude Code銆丆odex銆丆ursor銆乀rae銆侀€氫箟鐏电爜绛夊伐鍏锋椂锛?璇诲埌鐨勫洟闃熸妧鑳姐€佺紪鐮佽鍒欍€佸瓙浠ｇ悊銆佺幆澧冨彉閲忥紝鍏ㄩ儴鐢辫繖閲屽喅瀹氥€?
娌℃湁浜洪渶瑕佹墜鍔ㄥ鍒舵枃浠躲€傛垚鍛樺湪鑷繁鐢佃剳涓婅涓€娆?teamai CLI銆佹墽琛屼竴娆?`teamai init` 鎸囧悜鏈粨搴擄紝
涔嬪悗姣忔鎷変唬鐮侊紝teamai 浼氳嚜鍔ㄦ妸杩欓噷鐨勫唴瀹圭炕璇戞垚鍚勪釜宸ュ叿鑷繁鐨勫師鐢熸牸寮?锛坄.claude/skills/`銆乣.cursor/rules/`銆乣AGENTS.md` 閲岀殑鎵樼鍧椻€︹€︼級骞跺啓鍏ュ搴斾綅缃€?
```
       杩滅▼浠撳簱锛堟湰浠撳簱 main 鍒嗘敮锛?   https://gitee.com/zck200342/teamai.git
                鈹? teamai pull
                鈻?        鎴愬憳鐢佃剳涓婄殑 teamai 缂撳瓨
                鈹? 鎸夊悇宸ュ叿鑷繁鐨勬牸寮忔覆鏌?   鈹屸攢鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈹尖攢鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈹攢鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈹€鈹?Claude Code    Codex      Cursor    鍏跺畠宸ュ叿
```

## 涓変釜鍒嗘敮锛屽悇绠′竴浠朵簨

| 鍒嗘敮 | 鍐呭 | 鐢辫皝鍐?|
| --- | --- | --- |
| `master`锛堣繙绔粯璁ゅ垎鏀紝灏辨槸杩欓噷锛?| 鎶€鑳姐€佽鍒欍€佸瓙浠ｇ悊銆佺幆澧冨彉閲忓０鏄庛€佸洟闃熸枃妗?| 浜虹紪杈戯紝鎴?`teamai push` |
| `teamai-reports` | 鎴愬憳鍚嶅唽銆佷細璇濈粺璁?| teamai 鑷姩鎻愪氦锛屼笉瑕佹墜鏀?|
| `teamai-learnings` | 鍥㈤槦娌夋穩鐨勭粡楠?| 浜?review 鍚庡悎骞?|

鍚庝袱涓槸瀛ゅ効鍒嗘敮锛堜笌 main 娌℃湁鍏卞悓鍘嗗彶锛夛紝绗竴娆℃湁浜烘帴鍏ユ椂鎵嶄細鑷姩鍑虹幇锛屾殏鏃剁湅涓嶅埌鏄甯哥殑銆?
## 鐩綍缁撴瀯

```
teamai.yaml              鍥㈤槦韬唤锛氫粨搴撳湴鍧€銆佸钩鍙般€佽瑷€銆佷笅鍙戠瓥鐣ワ紙鍒垹锛?manifest/
  roles.yaml             瑙掕壊 鈫?鍛藉悕绌洪棿锛堣皝鑳芥嬁鍒板摢鎵硅祫婧愶級
  projects.yaml          椤圭洰 鈫?鍛藉悕绌洪棿锛堝彲閫夛級
skills/                  AI 鎶€鑳斤紝涓€涓妧鑳戒竴涓枃浠跺す锛岄噷闈㈡槸 SKILL.md
rules/                   缂栫爜瑙勫垯锛氬崟鏂囦欢 .md锛屾垨 <鍚嶅瓧>/RULE.md 鏂囦欢澶?agents/                  瀛愪唬鐞嗗畾涔夛紙.yaml锛屾垨 <鍚嶅瓧>/AGENT.md锛?claudemd/                鍐欒繘 CLAUDE.md / AGENTS.md 鐨勫洟闃熸墜鍐?env/
  env.yaml               闈炴晱鎰熺幆澧冨彉閲?  secrets.yaml           鏁忔劅鍙橀噺鐨勫０鏄庯紙鍙啓 key 涓庤幏鍙栧湴鍧€锛屾案涓嶅啓鍊硷級
docs/                    鍥㈤槦鏂囨。锛堝悓姝ュ埌鎴愬憳鏈湴鏂囨。鐩綍锛?hooks/                   閽╁瓙锛氫細璇濆紑濮?/ 缁撴潫鏃舵墽琛岃剼鏈?mcp/                     MCP 鏈嶅姟鍣ㄦ竻鍗?models/                  妯″瀷鍒悕
workflows/               宸ヤ綔娴侊紙鍙鐩?teamai 鑷甫鐨勫悓鍚嶅伐浣滄祦锛?scorers/                 璇勫垎鍣紙鍒ゆ柇绫讳换鍔＄敤锛?benchmarks/              璇勬祴濂椾欢
members/                 鍚嶅唽鍗犱綅锛堢湡姝ｇ殑鍚嶅唽鍦?teamai-reports 鍒嗘敮锛?```

涓ゆ潯鎽嗘斁瑙勫垯锛?
1. **鏀惧湪鏍圭骇 = 鎵€鏈夋垚鍛橀兘鏈?*锛歚rules/code-style.md`銆乣skills/team-conventions/`銆?2. **澶氫竴灞傜洰褰曞悕 = 鍛藉悕绌洪棿**锛歚rules/backend/api-errors/RULE.md` 鍙湪瑙掕壊澹版槑浜?`backend` 鍛藉悕绌洪棿鏃舵墠涓嬪彂銆?   鍚屽悕鏃讹紝鍛藉悕绌洪棿閲岀殑鏂囦欢**鏁翠綋鏇挎崲**鏍圭骇鐨勫悓鍚嶆枃浠讹紝涓嶆槸閫愯鍚堝苟銆?
## 鎴愬憳鎬庝箞鎺ュ叆锛? 姝ワ級

```bash
# 1. 瑁?CLI锛圢ode 20+锛夛紝宸茶杩囧彲璺宠繃
npm i -g teamai-cli

# 2. 鍦ㄨ嚜宸辩殑涓氬姟椤圭洰鐩綍閲屾帴鍏ワ紙瑙掕壊閫?dev 鎴?qa锛?cd 浣犵殑椤圭洰鐩綍
teamai init https://gitee.com/zck200342/teamai.git --role dev

# 3. 纭鎷垮埌浜嗕笢瑗?teamai doctor
teamai list
```

娉ㄦ剰锛欸itee 涓嶅湪 teamai 鍐呯疆鐨勫钩鍙板垪琛ㄩ噷锛屾墍浠?`teamai.yaml` 閲屽啓鐨勬槸 `provider: git`锛堥€氱敤 Git锛夈€?clone / pull / push 閮借蛋绯荤粺 git 鍜屽嚟鎹姪鎵嬶紝浣?*鑷姩寮€ PR銆佺綉椤典晶鎴愬憳鎺ュ彛涓嶅彲鐢?*鈥斺€?鎺ㄩ€佸悗瑕佷汉鍦?Gitee 缃戦〉涓婃墜鍔ㄥ紑鍚堝苟璇锋眰銆?
## 鏀瑰畬涔嬪悗鍥㈤槦鎬庝箞鎷垮埌

```bash
# 鎺ㄤ竴涓妧鑳藉埌鍒嗘敮锛屽啀鍘?Gitee 缃戦〉寮€鍚堝苟璇锋眰
teamai push --branch feat/new-skill

# 鍙帹鏌愪釜鎶€鑳?/ 鎺ㄥ叏閮?teamai push --skill my-skill
teamai push --all
```

鍚堝苟杩?main 涔嬪悗锛屽叾浠栨垚鍛樹笅娆?`teamai pull` 灏变細鏇存柊銆?`hooks/`銆乣mcp/`銆乣docs/` 杩欎笁绫讳笉璧?`push`锛岀洿鎺?`git commit` + `git push` 鍗冲彲銆?
## 甯歌鐤戦棶

- **鎴愬憳鏈湴涓轰粈涔堢湅涓嶅埌杩欎簺鏂囦欢锛?* 瀹冧滑琚覆鏌撴垚鍚勫伐鍏风殑鍘熺敓鏍煎紡锛屽苟涓斿啓杩涗簡 clone 鐨?`.git/info/exclude`锛?  涓嶄細鍑虹幇鍦ㄤ笟鍔′粨搴撶殑 `git status` 閲屻€?- **鏀逛簡鎶€鑳斤紝鎴愬憳澶氫箙鐢熸晥锛?* 涓嬫 `teamai pull`鈥斺€旈€氬父鍦ㄤ粬浠媺浠ｇ爜銆佹垨鍦?AI 宸ュ叿閲屽紑鏂颁細璇濇椂鑷姩瑙﹀彂銆?- **鍙兂缁欓儴鍒嗕汉鍙戞煇涓妧鑳斤紵** 鐢?`manifest/roles.yaml` 鐨勫懡鍚嶇┖闂达紝涓嶈涓鸿繖涓柊寤轰粨搴撱€?- **鏁忔劅淇℃伅鏀惧摢锛?* 姘歌繙涓嶆斁杩涗粨搴撱€俙env/secrets.yaml` 鍙０鏄?key 鍜岃幏鍙栧湴鍧€銆?- **浠撳簱鐜板湪鏄叕寮€鐨?*锛氶噷闈笉瑕佹斁鍐呴儴涓氬姟浠ｇ爜銆佺湡瀹炲瘑閽ャ€佸鎴锋暟鎹€傝绉佹湁灏卞湪 Gitee 浠撳簱璁剧疆閲屾敼鎴愮鏈夛紝
   骞舵妸鎴愬憳鍔犳垚寮€鍙戣€呫€?