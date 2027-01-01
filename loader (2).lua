--[[
  LOADER MULTI SCRIPT
  Jalankan file ini, pilih satu script di menu. Hanya script yang dipilih yang jalan.
  Kalau menu tidak muncul, ketik di chat: /run 1  (atau /run 2, dst.)
  Untuk ganti script: relog / restart executor, lalu jalankan loader lagi.
]]

-- ===== SCRIPT BAWAAN: FREE SCRIPT (isi asli, tidak diubah) =====
local function runFreeScript()
--[[
  BotHax v1.7.13  -  Growtopia proxy bot/hax dengan UI sederhana (ImGui)

  Hotkey   : INSERT = buka/tutup UI   |   HOME = ModFly   |   END = Auto Collect
  Chat     : /wd /dd /bd /bb /da otomatis kirim chat "<nama> dropped <jumlah> <lock>"
             (semua player lihat, toggle /dropchat)
  Commands : /bh /modfly /ghost /collect /antipickup /pullall /reme /leme /qeme /dropchat /takechat
           /pvb /pvbchat /amount /pcek /autospam /startspam /stopspam /btk /bj /btkset /autohost /hostad
           /wd /dd /bd /bb /da /res /ui
  v1.7     : fitur tambahan - lihat daftar lengkap di /bh (bagian v1.7)
             spin: /lewa /sleme /ceme /hol /allmode /sspin /achamp   visual: /tp /gemdetect /pe /setskin
             /blinkskin /antilag /slave /titles /spintitle /pingtag /bsdb   lock & bank: /blue /black /cbgl
             /buydl /buybgl /bank /dp /wt /modal /cdrop /ft   tools: /repull /calcu /hotkey /magscan /fps /rl
  v1.7.2   : Auto Cek Gems - gems yang keluar dari hasil break chandelier
             dideteksi otomatis: angka melayang di tiap tile + "(gems) Kiri:x Kanan:y = WIN" di chat.
             Perintah: /autogems /gemchat /gemmode /gemmaks <n> /gemarea <w> <h>
  v1.7.3   : fitur tambahan lainnya:
             /wr        : wrench blok = cek gems, wrench tile kosong = convert semua DL > BGL
             pukul telepon (ID bisa diganti /teleid) = auto convert semua DL jadi BGL
             /convert   : convert semua DL jadi BGL (kelipatan 100 DL)   /cek : cek gems sekarang
             /gems      : ambil semua gems di sekitar   /gembaris : wrench hitung per baris
             /idchand   : pasang 1 chand setelahnya, ID-nya dipakai Host Casino
             /tag       : tambah tag BotHax di depan chat   /menu : buka menu dialog game
             Social Portal (tombol teman) sekarang berisi tombol Host/Gems/Convert juga
  v1.7.4   : /pos1 /pos2 (fitur BJ): berdiri di atas display box player lalu ketik -
             box (tile di bawah kaki) + chand (tile yang dipijak) tersimpan otomatis,
             chand kiri & kanan untuk BTK juga ikut. Koordinat manual: /pos1 <x> <y>.
  v1.7.5   : /take       : ambil taruhan kedua display box (posisi /pos1 /pos2) ke inventory
             /win1 /win2 : drop seluruh pot dipotong tax ke display box pemenang (host manual)
             /stax <n>   : tax host dalam persen (contoh /stax 5 = 5%, pot 10000 WL -> tax 500)
  v1.7.6   : FIX /take: pile taruhan jatuh di tile player (di atas display box), bukan di
             tile box-nya - /take sekarang menghitung & mengambil dari display box + tile
             player sekaligus supaya WL selalu terdeteksi, plus otomatis jalan mendekati
             box sebelum mengambil. /win1 /win2 menjatuhkan bayaran tepat di tile pemenang.
  v1.7.7   : FIX /take: pot lama yang belum dibayar ikut terbayar round baru (P1 2 WL +
             P2 2 WL dibayar 14 WL karena pot /take sebelumnya menumpuk) - pot sekarang
             dihitung dari ambilan /take terakhir saja, pot lama dibuang & diberitahu.
             /winreset = buang pot pending. Object duplikat dari executor dihitung sekali.
  v1.7.8   : /starthost : auto host ala BJ untuk layout /pos1 /pos2 - tunggu taruhan P1 & P2
             (sama besar) -> ambil (mekanisme /take) -> 3 ronde: tiap ronde 1 chand per
             player ditaruh di tile yang sama (p1c1 / p2c1) -> total gems terbanyak menang,
             lewat 21 kalah -> bayar otomatis ke tile pemenang (pot dipotong tax /stax).
             /stophost = berhenti (taruhan dikembalikan). /cek: kalau /pos1 /pos2 sudah
             diset, tampil gems P1 vs P2 + siapa unggul.
  v1.7.9   : Social Portal diganti jadi UI BotHax PENUH - semua fitur asli portal
             (show guild member, friend list, dsb.) dihapus, isinya tombol BotHax per
             seksi: Cheat / Player / Host Manual / Start Host / Host Casino / Gems /
             Lainnya. Tombol baru: Ghost, Blink, Auto Pull, Pull All, Repull, Punch Vend,
             /pos1 /pos2, Winreset, Anti Lag, Anti Slave, FPS HUD. Klik tombol portal =
             portal di-refresh (tetap satu layar, bukan popup lain).
  v1.7.10  : Take Chat kini juga aktif untuk pickup MANUAL - kamu sendiri ambil lock
             (jalan / klik di atas pile, mis. taruhan di display box) -> pesan
             "XyrF Collected 1 BLACK" dikirim ke chat server, semua player lihat,
             TANPA perlu menyalakan Auto Collect. Nama lock huruf besar (WL/DL/BGL/BLACK),
             DL ikut diumumkan. Toggle tetap /takechat (default ON).
  v1.7.11  : Punch Collect (/pc) seperti fitur proxy Marvel "punch gems" - pukul tile
             yang ada object-nya (gems / lock / item) -> diambil otomatis tanpa harus
             jalan ke atasnya. Gems yang baru jatuh setelah pukulan (hasil break block,
             termasuk chandelier) juga diambil otomatis selama 2 detik. Tidak aktif saat
             Anti Pickup / game host sedang berjalan. Lock yang diambil tetap diumumkan
             ke semua player (Take Chat "XyrF Collected 1 BLACK").
  v1.7.12  : Pull Chat (/pullchat) - setiap kali menarik player (auto pull, pull all,
             repull, wrench pull, sentuh player) bot mengirim pesan chat ke server,
             semua player lihat, contoh: "XyrF Gas Juragan?" (nama kamu dari GetUserName).
             Teksnya bisa diganti (/pullchattext <teks>): placeholder <me> = nama kamu
             (GetUserName), <name> = nama player yang di-pull. Pesan dikirim berurutan
             dengan jeda minimum pull_chat_delay biar tidak kena rate limit chat.
  v1.7.13  : Punch Cek Gems (/pcek) - pukul tile = hitung semua gems yang drop di tile
             itu (ditunggu sampai jumlahnya berhenti bertambah), lalu dikirim ke chat
             server jadi SEMUA player lihat: "(gems) 25 gems di tile (12, 40)" plus
             angka melayang di tile-nya. Tile kosong (0 gems) hanya tampil overlay di
             layar sendiri biar tidak spam chat. Tidak aktif saat game host sedang
             berjalan; tile vend & telepon dilewati (punya fitur pukulan sendiri).
             Chat pembelian Punch Vend (/pvbchat, default ON): setiap beli lewat
             Punch Vend to Buy, bot mengirim "Berhasil Membeli <nama item> <jumlah>"
             ke chat (semua player lihat). Nama item diambil dari dialog vend
             ("...selling 1 World Lock for..."), kalau tidak ketangkap ditebak dari
             selisih inventory sebelum/sesudah beli (GetItemName / WL / DL / BGL / Black).
  v1.7.14  : Social Portal didesain ulang jadi hub elegan (bukan lagi satu layar
             penuh 40 tombol): portal utama berisi status ringkas (versi, world,
             tax, pot pending) + 6 seksi berikon - Host Manual, Host Casino,
             Cheat & Visual, Player Tools, Gems & Convert, Lainnya - tiap seksi
             punya layar sendiri, tombol apa pun me-refresh layar yang sama.
             Menu HOST MANUAL baru: status box P1/P2 + pot + tax, tombol
             Set P1/P2, TAKE, WIN P1, WIN P2, Reset Pot, Cek Gems, dan input
             tax (0-50) langsung dari portal (tombol Simpan Tax). Seluruh
             layar portal dibungkus satu IIFE supaya jumlah local variable
             level chunk tetap di bawah batas 200 local Lua.
  Hooks    : OnDraw, OnSendPacket, OnVariant, OnWorldTouch, OnSendPacketRaw

  Script ini memakai API proxy yang sama dengan contoh (RunThread, Sleep, AddHook,
  SendPacket, SendPacketRaw, GetLocal, GetObjectList, GetPlayerList, ImGui.*).
  Semua panggilan dibungkus pcall, jadi fitur yang tidak tersedia di executor
  hanya tidak aktif tanpa membuat script error.
]]

local VERSION  = "1.7.14"
local TAG      = "`0[`9ytXYRF`0]"
local CFG_FILE = "BotHax_config.ini"

local ITEM = {
  WORLD_LOCK = 242,
  DIAMOND_LOCK = 1796,
  BLUE_GEM_LOCK = 7188,
  BLACK_GEM_LOCK = 11550,
  -- v1.7
  GEMS       = 112,      -- gems yang jatuh dari chandelier (gem detector)
  CHAMPAGNE  = 1974,     -- dipakai sebelum spin roulette (auto champ)
  ROULETTE   = 758,      -- Roulette Wheel
  TELEPHONE  = 3898      -- telephone (beli DL / BGL, convert DL -> BGL)
}

local VK = {
  INSERT = 45, HOME = 36, END = 35,
  CONTROL = 17, LCONTROL = 162, RCONTROL = 163,
  SHIFT = 16, LSHIFT = 160, RSHIFT = 161
}

-- Warna rainbow skin (format ABGR), sama seperti yang dipakai contoh
local RAINBOW = {4023103999, 3531226367, 3578898943, 726390783, 713703935, 194314239, 3317842431, 2749215231, 4042322175}

-- palet blink skin (gradasi terang-gelap)
local BLINK = {3370516479, 3033464831, 2864971775, 2527912447, 2190853119, 2022356223, 1685231359,
  1348231359, 1348231359, 1685231359, 2022356223, 2190853119, 2527912447, 2864971775, 3033464831, 3370516479}

local floor, abs = math.floor, math.abs

-- ================= CONFIG =================
local cfg = {
  ui_open        = true,
  tab            = "HOME",
  ui_scale       = 100,
  ui_accent      = "Purple",
  ui_anim        = true,
  ui_sound       = false,
  modfly         = false,
  ghost          = false,
  auto_collect   = false,
  collect_range  = 4,
  collect_delay  = 200,
  punch_collect  = false,   -- v1.7.11 (/pc): pukul tile yang ada object-nya = ambil otomatis
  collect_mode   = "around",   -- "around" = sekitar player, "tile" = sekitar tile custom
  collect_tile_x = 0,
  collect_tile_y = 0,
  collect_filter = "",         -- daftar item ID dipisah koma, kosong = semua item
  anti_pickup    = false,
  tp_ctrl_click  = true,
  tp_shift_click = true,
  auto_respawn   = true,
  touch_pull     = false,
  touch_kick     = false,
  auto_pull      = false,      -- pull otomatis player yang baru masuk world
  auto_pull_skip = "",         -- nama yang tidak di-pull, dipisah koma
  wrench_mode    = "",   -- "", "pull", "kick", "worldban"
  -- Auto Spam: multi-slot, delay per pesan, warna rainbow/acak
  spam_enabled       = false,
  spam_rainbow       = false,
  spam_random_color  = false,
  spam_slots         = {
    {active = true, text = "HALLO 1", delay = 3000},
    {active = true, text = "HALLO 2", delay = 3000},
    {active = true, text = "HALLO 3", delay = 3000}
  },
  rainbow_skin   = false,
  rainbow_delay  = 150,
  spin_mode      = "",      -- "", "reme", "leme", atau "qeme" (satu mode aktif pada satu waktu)
  drop_chat      = true,    -- tampilkan pesan chat ala game saat drop lock (hanya di layar sendiri)
  drop_chat_public = true,  -- kirim pesan chat ke server saat drop lock (semua player lihat)
  drop_chat_delay  = 1500,  -- jarak minimum antar pesan drop (ms), agar tidak kena rate limit chat
  take_chat      = true,    -- kirim pesan chat ke server saat ambil lock, manual / auto collect (semua player lihat)
  take_chat_delay = 1500,   -- jarak minimum antar pesan take (ms), agar tidak kena rate limit chat
  -- v1.7.12: Pull Chat - pesan chat saat pull player, semua player lihat
  pull_chat      = true,    -- contoh: "XyrF Gas Juragan?" (nama kamu dari GetUserName)
  pull_chat_text = "`o<me>`` Gas Juragan?",  -- <me> = nama kamu (GetUserName), <name> = nama player yang di-pull
  pull_chat_delay = 1500,   -- jarak minimum antar pesan pull (ms)
  drop_item      = ITEM.WORLD_LOCK,
  drop_count     = 1,
  -- ===== v1.7: fitur tambahan =====
  tp_click         = false,   -- click-to-teleport: sentuh display box = pindah ke sana (/tp)
  tp_click_all     = false,   -- true = semua tile bisa diklik, bukan hanya display box
  tp_return        = false,   -- otomatis kembali ke posisi awal setelah teleport
  tp_return_delay  = 3000,    -- jeda sebelum kembali (ms)
  gemdetect        = false,   -- tampilkan jumlah gems di tile yang disentuh (/gemdetect)
  punch_gemcek     = false,   -- pukul tile = umumkan gems yang drop di tile itu ke semua player (/pcek)
  -- v1.7.2: Auto Cek Gems - gems hasil break chandelier diumumkan otomatis
  gem_auto         = false,   -- auto deteksi gems hasil break, lalu keluarkan angkanya (/autogems)
  gem_auto_chat    = true,    -- umumkan hasil juga di chat (semua player lihat, /gemchat)
  gem_auto_mode    = "tinggi",-- "tinggi" = gems terbanyak menang, "rendah" = terkecil menang (/gemmode)
  gem_auto_maks    = 21,      -- lebih dari ini kalah; dua-duanya lewat: terkecil menang (/gemmaks)
  gem_area_w       = 8,       -- jangkauan deteksi ke kiri/kanan dari posisi kamu (tile)
  gem_area_h       = 5,       -- jangkauan deteksi ke atas/bawah dari posisi kamu (tile)
  -- v1.7.3: fitur lainnya
  gem_row_only     = false,   -- wrench cek hanya menghitung baris yang di-tap (/gembaris)
  wrench_cek       = false,   -- wrench blok = cek gems, wrench tile kosong = convert DL > BGL (/wr)
  tele_punch       = true,    -- pukul tile telepon = auto convert semua DL jadi BGL
  tele_id          = 3898,    -- id tile telepon/phone di world (/teleid <id>)
  chand_id         = 340,     -- id item chandelier yang dipakai Host Casino (/idchand)
  chat_tag         = false,   -- tambahkan tag BotHax di depan chat (/tag)
  punch_effect     = 0,       -- id punch effect 0-255 (0 = normal), /pe <id>
  blink_skin       = false,   -- skin berkedip (/blinkskin)
  anti_lag         = false,   -- matikan render shadow / particle / object (/antilag)
  anti_slave       = false,   -- sembunyikan spammer slave (/slave) - sementara, tidak disimpan
  rank_titles      = false,   -- [Mods] / [Admin] / [Player] di depan nama (/titles)
  spin_titles      = false,   -- angka spin terakhir di belakang nama (/spintitle)
  ping_tag         = false,   -- ping ms di depan nama sendiri (/pingtag)
  short_spin       = false,   -- teks spin singkat (/sspin)
  auto_champ       = false,   -- pakai Champagne otomatis sebelum spin roulette (/achamp)
  block_sdb        = false,   -- blokir broadcast SB (/bsdb)
  show_bal         = false,   -- lihat modal player saat wrench (/smodal)
  tele_buy_dl      = false,   -- wrench telephone = beli 1 DL (100 WL) (/buydl)
  tele_buy_bgl     = false,   -- wrench telephone = beli BGL (/buybgl)
  tele_convert     = false,   -- wrench telephone = convert 100 DL -> 1 BGL (/cbgl)
  click_drop       = false,   -- klik item di inventory = drop (/cdrop)
  click_trash      = false,   -- klik item di inventory = trash (/ft)
  fps_limit        = 0,       -- 0 = tidak mengubah limit FPS client (/fps <n>)
  fps_hud          = false,   -- HUD FPS + ping walau UI tertutup (/fpshud)
  hotkey_cooldown  = 300,     -- jeda minimal antar hotkey custom (ms)
  hotkeys          = {        -- 8 slot hotkey custom (/hotkey)
    {key = 0, cmd = "", enabled = false},
    {key = 0, cmd = "", enabled = false},
    {key = 0, cmd = "", enabled = false},
    {key = 0, cmd = "", enabled = false},
    {key = 0, cmd = "", enabled = false},
    {key = 0, cmd = "", enabled = false},
    {key = 0, cmd = "", enabled = false},
    {key = 0, cmd = "", enabled = false}
  },
  -- Punch Vend to Buy: pukul vend = langsung beli tanpa konfirmasi
  vend_buy       = false,
  vend_amount    = 250,
  vend_chat      = true,     -- chat "Berhasil Membeli <item> <jumlah>" setiap beli vend (/pvbchat)
  -- Host Casino (BTK + BJ). bj_tax dipakai BTK & BJ.
  bj_tax          = 5,
  host_auto       = false,     -- Auto Host: mulai / cek gems / bayar otomatis saat taruhan cocok
  host_mode       = "BTK",     -- mode Auto Host: "BTK" atau "BJ"
  btk_min_bet_dl  = 0,         -- batas taruhan dalam DL, 0 = tanpa batas
  btk_max_bet_dl  = 0,
  btk_chand_source = "auto",   -- "auto" = remote dulu, chandelier cadangan | "magplant" | "chandelier"
  btk_auto_take_remote = true, -- ambil remote dari Magplant 5000 terdekat kalau habis
  btk_anti_balloon = false,
  host_ad_enabled = false,     -- iklan host otomatis (jeda saat game berjalan)
  host_ad_text    = "`9BTK `0/ `bBJ `9open! Min `2{min} DL`9. Drop your bet in the display box!",
  host_ad_interval = 60,       -- detik
  btk_pos         = {}         -- p1box p1c1 p1c2 p1c3 p2box p2c1 p2c2 p2c3 home tax mag
}

-- Key yang disimpan ke file config (ui/tab tidak perlu disimpan)
local CFG_KEYS = {
  "ui_scale", "ui_accent", "ui_anim", "ui_sound",
  "modfly", "ghost", "auto_collect", "collect_range", "collect_delay", "anti_pickup", "punch_collect",
  "collect_mode", "collect_tile_x", "collect_tile_y", "collect_filter",
  "tp_ctrl_click", "tp_shift_click", "auto_respawn", "touch_pull", "touch_kick",
  "auto_pull", "auto_pull_skip",
  "spam_enabled", "spam_rainbow", "spam_random_color", "spam_slots", "spin_mode", "drop_chat", "drop_chat_public", "drop_chat_delay", "take_chat", "take_chat_delay", "pull_chat", "pull_chat_text", "pull_chat_delay", "rainbow_skin", "rainbow_delay",
  "drop_item", "drop_count", "vend_buy", "vend_amount", "vend_chat", "bj_tax",
  "host_auto", "host_mode", "btk_min_bet_dl", "btk_max_bet_dl", "btk_chand_source",
  "btk_auto_take_remote", "btk_anti_balloon", "host_ad_enabled", "host_ad_text",
  "host_ad_interval", "btk_pos", "host_stats",
  -- v1.7
  "tp_click", "tp_click_all", "tp_return", "tp_return_delay", "gemdetect", "punch_gemcek", "punch_effect", "blink_skin",
  "gem_auto", "gem_auto_chat", "gem_auto_mode", "gem_auto_maks", "gem_area_w", "gem_area_h",
  "gem_row_only", "wrench_cek", "tele_punch", "tele_id", "chand_id", "chat_tag",
  "anti_lag", "rank_titles", "spin_titles", "ping_tag", "short_spin", "auto_champ", "block_sdb", "show_bal",
  "tele_buy_dl", "tele_buy_bgl", "tele_convert", "click_drop", "click_trash", "fps_limit", "fps_hud",
  "hotkey_cooldown", "hotkeys"
}

-- ================= STATE =================
local threads = {}
local ui = {fps = 60, frames = 0, ft = 0, errAt = 0, hookErrAt = 0, init = false, ping = 0, pingAt = 0}
local bypassPickup = false   -- true saat bot sedang mengirim paket collect sendiri
local renderUI              -- diisi nanti (dipakai hook OnDraw)
local drawFpsHud            -- HUD FPS kecil saat UI utama tertutup (v1.7)
local hostAutoLoop, hostAdLoop   -- diisi di bagian HOST CASINO (dipakai refreshThreads)

-- buka jendela UI dalam keadaan terbentang (ID baru = tidak terlipat)
local function openUI()
  cfg.ui_open = true
  ui.winId = (ui.winId or os.time()) + 1
  ui.init = false
end

-- ================= UTIL =================
local function log(msg)
  pcall(LogToConsole, TAG .. " " .. tostring(msg))
end

local function overlay(msg)
  pcall(SendVariantList, {[0] = "OnTextOverlay", [1] = tostring(msg)}, -1)
end

local function say(msg)
  pcall(SendPacket, 2, "action|input\n|text|" .. tostring(msg or "") .. "\n")
end

local function respawn()
  pcall(SendPacket, 2, "action|respawn\n")
end

local function localPlayer()
  local ok, me = pcall(GetLocal)
  if ok then
    return me
  end
  return nil
end

local function currentWorld()
  local ok, w = pcall(GetWorld)
  if ok and w and w.name and w.name ~= "" and w.name ~= "EXIT" then
    return w.name
  end
  return "-"
end

-- os.clock() = waktu nyata di Windows, tetapi waktu CPU di Android/Linux (Sleep tidak dihitung).
-- Di luar Windows pakai akumulasi dt dari OnDraw, dengan os.time() sebagai cadangan.
local IS_WINDOWS = type(package) == "table" and type(package.config) == "string" and package.config:sub(1, 1) == "\\"
local clockBase, clockLast = os.time(), 0
local function nowMs()
  if IS_WINDOWS then
    return floor(os.clock() * 1000)
  end
  local t = floor(math.max(ui.frameMs or 0, (os.time() - clockBase) * 1000))
  if t > clockLast then clockLast = t end
  return clockLast
end

local function keyDown(vk)
  if type(GetAsyncKeyState) ~= "function" then
    return false
  end
  local ok, v = pcall(GetAsyncKeyState, vk)
  v = tonumber(v) or 0
  return ok and (v < 0 or v >= 32768)
end

local function ctrlHeld()
  return keyDown(VK.CONTROL) or keyDown(VK.LCONTROL) or keyDown(VK.RCONTROL)
end

local function shiftHeld()
  return keyDown(VK.SHIFT) or keyDown(VK.LSHIFT) or keyDown(VK.RSHIFT)
end

local function stateText(on)
  return on and "`2ON" or "`4OFF"
end

-- ================= EXTRA STATE / UTIL (fitur tambahan v1.7) =================
-- State untuk fitur tambahan. Dideklarasikan di sini supaya bisa
-- dipakai oleh bagian script yang lebih awal (wrench, spin label, onSpawn).
local X = {
  base = {}, wid = {}, mod = {}, spin = {}, hidden = {}, hol = {},   -- name tag / anti slave / HOL
  lastPull = nil,          -- player terakhir yang di-pull (untuk /repull)
  punchPkt = nil,          -- salinan paket state (type 20) terakhir, dipakai punch effect
  champAt = 0, champResend = false,
  gemTouch = {},           -- throttle gem detector per tile
  bank = 0,                -- saldo BGL di bank (disinkronkan dari pesan "BGLs in the Bank")
  capture = nil,           -- slot hotkey yang sedang menunggu penekanan tombol
  idchandArmed = false,    -- v1.7.3: /idchand aktif, item yang dipasang berikutnya = ID chand
  calcInput = "", calcResult = "",
  mag = {running = false, waiting = false, cur = nil, mags = {}, world = ""}
}

function X.plainName(s)
  return (tostring(s or ""):gsub("`.", ""))
end

-- kirim varlist ke client sendiri. Coba bentuk (varlist, netid, 0) dulu,
-- kalau executor menolak argumen ke-3 pakai bentuk (varlist, netid).
function X.sendVariant(v, netid)
  if not pcall(SendVariantList, v, netid or -1, 0) then
    pcall(SendVariantList, v, netid or -1)
  end
end

-- nama "spammer slave" (bot iklan milik proxy lain)
function X.isSlaveName(name)
  local n = X.plainName(name):lower()
  return n:find("spammer slave", 1, true) ~= nil
    or n:find("spammer_slave", 1, true) ~= nil
    or n:find("'s slave", 1, true) ~= nil
end

function X.isOnField(v)
  return v == true or (tonumber(v) or 0) > 0
end

-- jenis lock (dipakai click drop / trash supaya lock tidak ikut ter-drop / terbuang)
X.LOCKS = {[ITEM.WORLD_LOCK] = true, [ITEM.DIAMOND_LOCK] = true, [ITEM.BLUE_GEM_LOCK] = true, [ITEM.BLACK_GEM_LOCK] = true}
-- ================= THREAD MANAGER =================
local function stopThread(name)
  local t = threads[name]
  if t then
    t.alive = false
    threads[name] = nil
  end
end

local function startThread(name, loop)
  if threads[name] or type(RunThread) ~= "function" then
    return
  end
  local t = {alive = true}
  threads[name] = t
  RunThread(function()
    while t.alive do
      local ok, err = pcall(loop)
      if not ok then
        log("`4[" .. name .. "] error: " .. tostring(err))
        Sleep(1000)
      end
      Sleep(10)   -- pengaman: loop yang langsung return tidak membekukan client
    end
  end)
end

local function restartThread(name, enabled, loop)
  if enabled then
    startThread(name, loop)   -- tidak berbuat apa-apa kalau sudah jalan
  else
    stopThread(name)
  end
end

-- ================= FEATURES =================
local function setModfly(on)
  cfg.modfly = on and true or false
  pcall(ChangeValue, "[C] Modfly", cfg.modfly)
  pcall(ChangeValue, "[C] ModFly", cfg.modfly)
  log("`wModFly: " .. stateText(cfg.modfly))
end

local function toggleGhost()
  cfg.ghost = not cfg.ghost
  pcall(SendPacket, 2, "action|input\n|text|/ghost\n")
  log("`wGhost Mode: " .. stateText(cfg.ghost))
end

-- ================= TAKE CHAT =================
-- Saat lock (WL / DL / BGL / Black) diambil, bot mengirim pesan chat
-- "XyrF Collected 1 BLACK" lewat server, jadi semua player di world melihatnya.
-- Sumber take: (1) Auto Collect, (2) pickup MANUAL kamu sendiri - jalan / klik di
-- atas pile lock (mis. mengambil taruhan dari display box) TANPA perlu Auto Collect
-- (v1.7.10, lihat manualTakeChat). Pesan digabung per jenis lock dan dibatasi
-- take_chat_delay agar tidak spam.
local TAKE_CHAT_IDS = {
  [ITEM.WORLD_LOCK] = true,
  [ITEM.DIAMOND_LOCK] = true,
  [ITEM.BLUE_GEM_LOCK] = true,
  [ITEM.BLACK_GEM_LOCK] = true
}
local takePending = {}          -- [itemId] = jumlah yang menunggu dikirim
local takeLastSent = 0
local TAKE_NAMES = {}           -- diisi setelah DROP_CHAT_NAMES tersedia (lihat bawah)

-- nama player sendiri untuk chat take: GetUserName dari executor dulu,
-- kalau tidak tersedia pakai nama dari GetLocal
local function myName()
  for _, fn in ipairs({"GetUserName", "GetUsername", "GetUsernameByNetID"}) do
    local f = _G[fn]
    if type(f) == "function" then
      local ok, name = pcall(f)
      if ok and type(name) == "string" and name ~= "" then
        return name
      end
    end
  end
  local me = localPlayer()
  return (me and me.name) and tostring(me.name) or "You"
end

local function itemIdOf(o)
  local id = tonumber(o.id or o.itemid or o.item_id or o.iid)
  return id
end

-- urutan lock di pesan take: terbesar dulu (Black, BGL, DL, WL)
local TAKE_CHAT_ORDER = {ITEM.BLACK_GEM_LOCK, ITEM.BLUE_GEM_LOCK, ITEM.DIAMOND_LOCK, ITEM.WORLD_LOCK}

local function takeChatFlush()
  local parts = {}
  for _, id in ipairs(TAKE_CHAT_ORDER) do
    local cnt = takePending[id] or 0
    if cnt > 0 then
      parts[#parts + 1] = "`2" .. cnt .. " " .. (TAKE_NAMES[id] or ("item " .. id)) .. "``"
    end
    takePending[id] = nil
  end
  for id, cnt in pairs(takePending) do   -- item lain (kalau ada)
    if cnt > 0 then
      parts[#parts + 1] = "`2" .. cnt .. " " .. (TAKE_NAMES[id] or ("item " .. id)) .. "``"
    end
    takePending[id] = nil
  end
  if #parts == 0 then
    return
  end
  say("`o" .. myName() .. "`` Collected " .. table.concat(parts, ", "))
  takeLastSent = nowMs()
end

-- thread: mengirim pesan yang tertunda setelah jeda minimum tercapai
local function takeChatLoop()
  while true do
    if not cfg.take_chat then
      takePending = {}
      stopThread("takechat")
      return
    end
    local any = false
    for _, cnt in pairs(takePending) do
      if cnt > 0 then any = true end
    end
    if any then
      local wait = cfg.take_chat_delay - (nowMs() - takeLastSent)
      if wait > 0 then
        Sleep(wait)
      end
      if not cfg.take_chat then
        takePending = {}
        stopThread("takechat")
        return
      end
      takeChatFlush()
    end
    Sleep(50)
  end
end

local function takeChatQueue(id, count)
  if not cfg.take_chat or not TAKE_CHAT_IDS[id] then
    return
  end
  count = floor(tonumber(count) or 1)
  if count <= 0 then
    return
  end
  takePending[id] = (takePending[id] or 0) + count
end

-- dipanggil setelah satu kali selesai scan: kirim langsung kalau boleh, kalau tidak
-- thread takechat akan mengirimnya setelah jeda minimum
local function takeChatKick()
  local any = false
  for _, cnt in pairs(takePending) do
    if cnt > 0 then any = true end
  end
  if not any then
    return
  end
  if nowMs() - takeLastSent >= cfg.take_chat_delay then
    takeChatFlush()
  end
  if not threads["takechat"] then
    startThread("takechat", takeChatLoop)
  end
end

-- ================= TAKE CHAT MANUAL (v1.7.10) =================
-- Paket pickup (type 11) yang dikirim CLIENT SENDIRI (bukan bot, lihat bypassPickup):
-- kamu jalan / klik di atas pile lock, mis. mengambil taruhan dari display box.
-- Itemnya dicari di object list; kalau lock -> diumumkan "XyrF Collected 1 BLACK"
-- ke semua player. Tidak perlu menyalakan Auto Collect.
-- Dipanggil dari hook OnSendPacketRaw.
local manualTaken = {}          -- oid yang sudah pernah diumumkan (cegah dobel / retry)
local manualTakenN = 0

local function manualTakeChat(pkt)
  if not cfg.take_chat or type(pkt) ~= "table" then
    return
  end
  local oid = tonumber(pkt.value)
  if oid and manualTaken[oid] then
    return
  end
  local ok, objs = pcall(GetObjectList)
  if not ok or type(objs) ~= "table" then
    return
  end
  local target = nil
  if oid then
    for _, o in pairs(objs) do
      if o and tonumber(o.oid) == oid then
        target = o
        break
      end
    end
  end
  if not target then
    -- cadangan: beberapa client tidak mengisi object id di paket pickup,
    -- cocokkan dari posisi paket dengan object lock yang belum diumumkan
    local px, py = tonumber(pkt.x), tonumber(pkt.y)
    if px and py then
      local bestD = 32
      for _, o in pairs(objs) do
        if o and o.pos then
          local id = itemIdOf(o)
          local ooid = tonumber(o.oid)
          if id and TAKE_CHAT_IDS[id] and not (ooid and manualTaken[ooid]) then
            local d = math.max(abs(o.pos.x - px), abs(o.pos.y - py))
            if d < bestD then
              bestD, target = d, o
            end
          end
        end
      end
      if target then
        oid = tonumber(target.oid) or oid
      end
    end
  end
  if oid then
    if manualTaken[oid] then
      return
    end
    manualTaken[oid] = true
    manualTakenN = manualTakenN + 1
    if manualTakenN > 500 then    -- jaga memori: oid lama pasti sudah hilang dari world
      manualTaken, manualTakenN = {}, 0
    end
  end
  local id = target and itemIdOf(target)
  if not id or not TAKE_CHAT_IDS[id] then
    return
  end
  takeChatQueue(id, tonumber(target.count) or tonumber(target.amount) or 1)
  takeChatKick()
end

-- ================= PULL CHAT (v1.7.12) =================
-- Setiap kali menarik (pull) player - auto pull, pull all, repull, wrench pull,
-- sentuh player - bot mengirim pesan chat ke server (semua player lihat),
-- contoh: "XyrF Gas Juragan?" (nama kamu dari GetUserName, lihat myName()).
-- Teks bisa diganti (/pullchattext <teks>): placeholder <me> = nama kamu,
-- <name> = nama player yang di-pull. Pesan dikirim berurutan dengan jeda minimum
-- pull_chat_delay (queue, biar tidak kena rate limit chat saat pull banyak player).
local pullPending = {}          -- antrian nama player yang baru di-pull
local pullLastSent = 0

local function pullChatRender(pname)
  local me = myName()
  local tpl = tostring(cfg.pull_chat_text)
  if tpl == "" then
    tpl = "`o<me>`` Gas Juragan?"
  end
  return (tpl:gsub("<me>", function() return me end)
             :gsub("<name>", function() return (pname ~= "" and pname or "?") end))
end

local function pullChatLoop()
  while true do
    if not cfg.pull_chat then
      pullPending = {}
      stopThread("pullchat")
      return
    end
    if #pullPending > 0 then
      local wait = (cfg.pull_chat_delay or 1500) - (nowMs() - pullLastSent)
      if wait > 0 then
        Sleep(wait)
      end
      if not cfg.pull_chat then
        pullPending = {}
        stopThread("pullchat")
        return
      end
      local name = table.remove(pullPending, 1)
      if name then
        say(pullChatRender(name))
        pullLastSent = nowMs()
      end
    else
      stopThread("pullchat")
      return
    end
    Sleep(40)
  end
end

local function pullChatQueue(name)
  if not cfg.pull_chat then
    return
  end
  -- batasi antrian (Pull All di world ramai = maks 15 pesan menunggu)
  if #pullPending < 15 then
    pullPending[#pullPending + 1] = tostring(name or "")
  end
  if not threads["pullchat"] then
    startThread("pullchat", pullChatLoop)
  end
end

-- ================= PUNCH COLLECT (/pc, v1.7.11 - seperti Marvel "punch gems") =================
-- Pukul tile yang ada object-nya (gems / lock / item) -> object di tile itu (dan tepat
-- di atasnya) diambil otomatis, tanpa harus jalan / berdiri di atasnya. Gems yang baru
-- jatuh setelah pukulan (hasil break block / chandelier) ikut diambil lewat watcher.
-- Tidak aktif saat Anti Pickup / game host berjalan (gems skor game tidak boleh terambil).
-- Dipanggil dari hook OnSendPacketRaw lewat RunThread (ada Sleep, tidak boleh di hook).
local function punchCollectTile(x, y)
  if cfg.anti_pickup or ui.hostBusy then
    return 0
  end
  local ok, objs = pcall(GetObjectList)
  if not ok or type(objs) ~= "table" then
    return 0
  end
  local n = 0
  for _, o in pairs(objs) do
    if o and o.pos and o.oid then
      local ox, oy = floor(o.pos.x / 32), floor(o.pos.y / 32)
      -- object di tile yang dipukul, atau tepat di atasnya (item di atas block)
      if ox == x and (oy == y or oy == y - 1) then
        bypassPickup = true
        pcall(SendPacketRaw, false, {type = 11, value = o.oid, x = o.pos.x, y = o.pos.y})
        bypassPickup = false
        takeChatQueue(itemIdOf(o) or 0, tonumber(o.count) or tonumber(o.amount) or 1)
        n = n + 1
        Sleep(60)
      end
    end
  end
  if n > 0 then
    takeChatKick()
  end
  return n
end

local function collectArea(range)
  local me = localPlayer()
  if not me or not me.pos then
    return 0
  end
  local ok, objs = pcall(GetObjectList)
  if not ok or type(objs) ~= "table" then
    return 0
  end
  -- pusat scan: posisi player, atau tile custom
  local mx, my
  if cfg.collect_mode == "tile" then
    mx, my = cfg.collect_tile_x, cfg.collect_tile_y
  else
    mx, my = floor(me.pos.x / 32), floor(me.pos.y / 32)
  end
  -- filter item custom (kosong = semua)
  local filter = nil
  if cfg.collect_filter ~= "" then
    filter = {}
    for id in tostring(cfg.collect_filter):gmatch("%d+") do
      filter[tonumber(id)] = true
    end
    if not next(filter) then
      filter = nil
    end
  end
  local n = 0
  local wasAuto = cfg.auto_collect
  for _, o in pairs(objs) do
    if wasAuto and not cfg.auto_collect then
      break
    end
    if o and o.pos and o.oid then
      local ox, oy = floor(o.pos.x / 32), floor(o.pos.y / 32)
      local allowed = true
      if filter then
        allowed = filter[itemIdOf(o) or -1] == true
      end
      local inArea = allowed and abs(ox - mx) <= range and abs(oy - my) <= range
      -- mode tile: item hanya bisa diambil dari dekat, jadi jalan dulu ke sana
      if inArea and cfg.collect_mode == "tile" then
        local function near()
          local p = localPlayer()
          return p and p.pos and abs(floor(p.pos.x / 32) - ox) <= 1 and abs(floor(p.pos.y / 32) - oy) <= 1
        end
        if not near() then
          pcall(FindPath, ox, oy)
          Sleep(350)
          inArea = near()   -- lewati kalau tidak terjangkau
        end
      end
      local key = currentWorld() .. ":" .. tostring(o.oid)
      ui.tried = ui.tried or {}
      local prev = ui.tried[key]
      if inArea and not (prev and nowMs() - prev < 1500) then
        ui.tried[key] = nowMs()
        bypassPickup = true
        pcall(SendPacketRaw, false, {type = 11, value = o.oid, x = o.pos.x, y = o.pos.y})
        bypassPickup = false
        if not prev then
          takeChatQueue(itemIdOf(o) or 0, tonumber(o.count) or 1)
        end
        n = n + 1
        if n % 6 == 0 then
          Sleep(20)
        end
      end
    end
  end
  if n > 0 then
    takeChatKick()
  end
  return n
end

local function wrenchAction(netid, button)
  netid = tonumber(netid)
  if not netid then
    return
  end
  if button == "pull" then
    -- v1.7: simpan target terakhir untuk /repull
    local rec = {netid = netid, userid = 0, name = ""}
    local me = localPlayer()
    if not (me and tonumber(me.netid) == netid) then
      local ok, list = pcall(GetPlayerList)
      if ok and type(list) == "table" then
        for _, p in pairs(list) do
          if tonumber(p.netid) == netid then
            rec.userid = floor(tonumber(p.userid) or 0)
            rec.name = X.plainName(p.name)
            break
          end
        end
      end
    end
    X.lastPull = rec
    pullChatQueue(rec.name)   -- v1.7.12: pesan chat "Gas Juragan?" saat pull (semua player lihat)
  end
  if cfg.show_bal then
    -- v1.7: setelah aksi wrench, buka inventory player untuk melihat modalnya
    RunThread(function()
      Sleep(120)
      pcall(SendPacket, 2, "action|dialog_return\ndialog_name|popup\nnetID|" .. tostring(netid) .. "|\nbuttonClicked|viewinv\n")
    end)
  end
  pcall(SendPacket, 2, "action|dialog_return\ndialog_name|popup\nnetID|" .. tostring(netid) .. "|\nbuttonClicked|" .. button .. "\n")
end

-- ================= AUTO WRENCH =================
local WRENCH_NAMES = {pull = "Pull", kick = "Kick", worldban = "World Ban"}

-- klik mode yang sama sekali lagi untuk mematikan
local function setWrench(mode)
  if cfg.wrench_mode == mode then
    mode = ""
  end
  cfg.wrench_mode = mode
  log("`wAuto Wrench: " .. (WRENCH_NAMES[mode] and ("`2" .. WRENCH_NAMES[mode]) or "`4OFF"))
end

-- ================= AUTO PULL =================
-- admin world (nama `2 / `^), moderator (mstate / smstate / @), invisible,
-- dan nama di daftar skip tidak di-pull
function ui.isProtected(name, data)
  if name:find("`2", 1, true) or name:find("`^", 1, true) or name:find("@", 1, true) then
    return true
  end
  if data:match("mstate|([1-9])") or data:match("smstate|([1-9])") or data:match("invis|([1-9])") then
    return true
  end
  local plain = name:gsub("`.", ""):lower()
  for entry in tostring(cfg.auto_pull_skip):gmatch("[^,]+") do
    local skip = entry:match("^%s*(.-)%s*$"):lower()
    -- cocokkan nama utuh, boleh diikuti gelar (mis. " [BOOST]")
    if skip ~= "" and (plain == skip or plain:sub(1, #skip + 1) == skip .. " ") then
      return true
    end
  end
  return false
end

function ui.onSpawn(data)
  -- v1.7: simpan nama asli / status mod / world id untuk name tag & anti slave
  local nowWorld = currentWorld()
  if nowWorld ~= "-" and nowWorld ~= X.world then
    X.world, X.hidden = nowWorld, {}
    manualTaken, manualTakenN = {}, 0   -- v1.7.10: oid dunia baru tidak sama dengan dunia lama
  end
  local spawnNet = tonumber(data:match("netID|(%d+)"))
  local spawnName = data:match("name|([^\n]*)")
  if spawnNet then
    if spawnName and spawnName ~= "" then
      X.base[spawnNet] = spawnName
    end
    X.mod[spawnNet] = (data:match("mstate|([1-9])") or data:match("smstate|([1-9])")) and true or false
    X.wid[spawnNet] = tonumber(data:match("PlayerWorldID|(%d+)")) or X.wid[spawnNet] or 0
    X.spin[spawnNet] = nil
  end
  if cfg.anti_slave and spawnNet and spawnName and X.isSlaveName(spawnName) and not data:find("type|local", 1, true) then
    -- sembunyikan spammer slave yang baru masuk
    X.hidden[spawnNet] = data
    X.sendVariant({[0] = "OnRemove", [1] = "netID|" .. spawnNet, [2] = "pId|1"}, -1)
    return true
  end
  if data:find("type|local", 1, true) then
    ui.joinedAt = nowMs()   -- kita sendiri baru masuk world
    return
  end
  if not cfg.auto_pull then
    return
  end
  local netid = tonumber(data:match("netID|(%d+)"))
  local name = data:match("name|([^\n]*)")
  if not netid or not name or ui.isProtected(name, data) then
    return
  end
  local seenAt, world = nowMs(), currentWorld()
  RunThread(function()
    Sleep(1000)
    -- player yang sudah ada saat kita masuk world tidak di-pull
    if ui.joinedAt and math.abs(seenAt - ui.joinedAt) < 3000 then
      return
    end
    if not cfg.auto_pull or currentWorld() ~= world then
      return
    end
    local ok, list = pcall(GetPlayerList)
    if not ok or type(list) ~= "table" then
      return
    end
    for _, p in pairs(list) do
      if tonumber(p.netid) == netid then
        local current = tostring(p.name or name)
        if not ui.isProtected(current, data) then
          wrenchAction(netid, "pull")
          log("`2Auto Pull: `w" .. current)
        end
        return
      end
    end
  end)
end

local function pullAll()
  local ok, list = pcall(GetPlayerList)
  if not ok or type(list) ~= "table" then
    log("`4Tidak bisa membaca player list")
    return
  end
  local me = localPlayer()
  local myNet = me and tonumber(me.netid) or -1
  local n = 0
  for _, p in pairs(list) do
    local netid = tonumber(p.netid)
    local uid = tonumber(p.userid) or 0
    if netid and netid > 0 and netid ~= myNet and uid > 1 then
      wrenchAction(netid, "pull")
      n = n + 1
      Sleep(150)
    end
  end
  log("`2Pull All: `w" .. n .. " player")
end

local function playerAtTile(tx, ty)
  local ok, list = pcall(GetPlayerList)
  if not ok or type(list) ~= "table" then
    return nil
  end
  local me = localPlayer()
  local myNet = me and tonumber(me.netid) or -1
  for _, p in pairs(list) do
    local netid = tonumber(p.netid)
    if netid and netid ~= myNet and p.pos and floor(p.pos.x / 32) == tx and floor(p.pos.y / 32) == ty then
      return netid, p.name
    end
  end
  return nil
end

local dropChat -- diisi di bawah

local function dropItem(itemId, count)
  itemId = floor(tonumber(itemId) or 0)
  count = floor(tonumber(count) or 0)
  if itemId <= 0 or count <= 0 then
    log("`4Item / count tidak valid")
    return
  end
  if type(GetItemCount) == "function" then
    local ok, held = pcall(GetItemCount, itemId)
    if ok and (tonumber(held) or 0) < count then
      log("`4Stok item " .. itemId .. " tidak cukup")
      return
    end
  end
  pcall(SendPacket, 2, "action|dialog_return\ndialog_name|drop\nitem_drop|" .. itemId .. "|\nitem_count|" .. count)
  dropChat(itemId, count)
  log("`2Drop " .. count .. "x item " .. itemId)
end

local function sendSkinColor(color, netid)
  pcall(SendVariantList, {[0] = "OnChangeSkin", [1] = color}, netid or -1)
end

-- ================= AUTO SPAM =================
-- Beberapa slot pesan, masing-masing punya delay sendiri. Pesan dikirim bergantian
-- sesuai urutan slot yang aktif. Bisa rainbow (per huruf) atau warna acak.
local SPAM_COLORS = {"`2", "`3", "`4", "`5", "`6", "`7", "`8", "`9", "`b", "`p", "`c", "`e", "`o"}
local SPAM_MAX_SLOTS = 8
math.randomseed(os.time())

local function spamFormatText(txt)
  txt = tostring(txt or "")
  if txt == "" then
    return ""
  end
  if not cfg.spam_rainbow then
    if not cfg.spam_random_color then
      return txt
    end
    return SPAM_COLORS[math.random(1, #SPAM_COLORS)] .. txt
  end
  local out, ci = {}, 1
  -- buang kode warna lama, lalu pecah per karakter UTF-8 (bukan per byte)
  txt = txt:gsub("`.", "")
  for ch in txt:gmatch("[%z\1-\127\194-\244][\128-\191]*") do
    if ch == " " or ch == "\t" then
      out[#out + 1] = ch
    else
      out[#out + 1] = SPAM_COLORS[ci] .. ch
      ci = ci % #SPAM_COLORS + 1
    end
  end
  return table.concat(out)
end

local function spamActiveSlots()
  local list = {}
  for _, s in ipairs(cfg.spam_slots) do
    if s.active ~= false and s.text and s.text ~= "" then
      list[#list + 1] = s
    end
  end
  return list
end

local refreshThreads -- dideklarasikan dulu, diisi di bawah
local spamRun = 0      -- nomor loop spam yang masih berlaku

local function setSpam(on)
  cfg.spam_enabled = on and true or false
  refreshThreads()
  local msg = cfg.spam_enabled and "`aAuto-Spam is now `2STARTED" or "`aAuto-Spam is now `4STOPPED"
  log(msg)
  overlay(msg)
end

local function spamLoop()
  spamRun = spamRun + 1
  local run = spamRun
  local idx = 1
  while cfg.spam_enabled and run == spamRun do
    local slots = spamActiveSlots()
    if #slots == 0 then
      Sleep(500)
    else
      if idx > #slots then
        idx = 1
      end
      local s = slots[idx]
      idx = idx + 1
      say(spamFormatText(s.text))
      local d = math.max(200, tonumber(s.delay) or 3000)
      local waited = 0
      while cfg.spam_enabled and run == spamRun and waited < d do
        local step = math.min(100, d - waited)
        Sleep(math.max(20, step + math.random(-10, 15)))
        waited = waited + step
      end
    end
  end
end

-- slot disimpan sebagai "1|teks|3000~1|teks|3000"
local function spamEncodeSlots()
  local parts = {}
  for _, s in ipairs(cfg.spam_slots) do
    local txt = tostring(s.text or ""):gsub("[|%c~]", " ")
    parts[#parts + 1] = (s.active and "1" or "0") .. "|" .. txt .. "|" .. tostring(floor(tonumber(s.delay) or 3000))
  end
  return table.concat(parts, "~")
end

local function spamDecodeSlots(str)
  local out = {}
  for slot in tostring(str or ""):gmatch("[^~]+") do
    local a, txt, d = slot:match("^(%d)|([^|]*)|(%d+)$")
    if a then
      out[#out + 1] = {active = a == "1", text = txt, delay = tonumber(d) or 3000}
    end
  end
  return out
end

-- Mulai / hentikan thread sesuai config
function refreshThreads()
  restartThread("collect", cfg.auto_collect, function()
    if not ui.hostBusy then
      collectArea(cfg.collect_range)
    end
    Sleep(math.max(50, cfg.collect_delay))
  end)
  restartThread("spam", cfg.spam_enabled, spamLoop)
  restartThread("rainbow", cfg.rainbow_skin or cfg.blink_skin, function()
    local me = localPlayer()
    local netid = me and tonumber(me.netid) or -1
    -- v1.7: palet rainbow atau blink, sesuai mode yang aktif
    local pal = cfg.rainbow_skin and RAINBOW or BLINK
    for _, color in ipairs(pal) do
      if not (cfg.rainbow_skin or cfg.blink_skin) or pal ~= (cfg.rainbow_skin and RAINBOW or BLINK) then
        break
      end
      sendSkinColor(color, netid)
      Sleep(math.max(60, cfg.rainbow_delay))
    end
  end)
  restartThread("hostauto", cfg.host_auto, function()
    if hostAutoLoop then hostAutoLoop() end
  end)
  restartThread("hostads", cfg.host_ad_enabled, function()
    if hostAdLoop then hostAdLoop() end
  end)
end


-- ================= REME (spin roulette) =================
-- Hasil spin ("spun the wheel") diberi label
-- X3 (menang 3x), LOSE, atau angka biasa.
local function isReme(n)
  n = tonumber(n)
  if not n then
    return "", ""
  end
  local digit = tostring(floor(n / 10) + n % 10):sub(-1)
  if n == 19 or n == 28 or n == 0 then
    return "`2" .. digit, "`b[`2 X3 `b]"
  end
  if n == 29 or n == 10 or n == 1 then
    return "`4" .. digit, "`b[`4 LOSE `b]"
  end
  return "`c" .. digit, ""
end

local function isQeme(n)
  n = tonumber(n)
  if not n then
    return "", ""
  end
  local digit = n >= 10 and tostring(n):sub(-1) or tostring(n)
  if n == 0 or digit == "1" then
    return "`4" .. digit, "`b[`4 LOSE `b]"
  end
  if n == 10 or n == 20 or n == 30 then
    return "`2" .. digit, "`b[`2 X3 `b]"
  end
  return "`c" .. digit, ""
end

local function isLeme(n)
  n = tonumber(n)
  if not n then
    return "", ""
  end
  local digit = tostring(floor(n / 10) + n % 10):sub(-1)
  if n == 19 or n == 28 or n == 0 then
    return "`20", "`b[`2 X4 `b]"
  end
  if n == 1 or n == 29 or n == 10 then
    return "`2" .. digit, "`b[`2 X3 `b]"
  end
  if n == 11 or n == 2 or n == 20 or n == 9 or n == 27 or n == 36 or n == 18 then
    return "`4" .. digit, "`b[`4 LOSE `b]"
  end
  return "`c" .. digit, ""
end

-- ================= SPIN LABEL TAMBAHAN (v1.7) =================
-- Aturan hasil spin Lewa / Leme Super / Ceme / HOL.
local SLEME_LOSE = {[11] = true, [2] = true, [20] = true, [9] = true, [27] = true, [36] = true, [18] = true, [3] = true, [12] = true, [30] = true, [21] = true, [0] = true}
local CEME_X3 = {[1] = true, [29] = true, [10] = true, [2] = true, [11] = true, [20] = true}
local CEME_HOST = {[21] = true, [12] = true, [3] = true, [30] = true}
local CEME_LOSE = {[9] = true, [27] = true, [36] = true, [18] = true}

local function isLewa(n)
  n = tonumber(n)
  if not n then
    return "", ""
  end
  local digit = n >= 10 and tostring(n):sub(-1) or tostring(n)
  if n == 0 then
    return "`4" .. digit, "`b[`4 LOSE `b]"
  end
  if n == 9 or n == 19 or n == 29 then
    return "`2" .. digit, "`b[`2 X3 `b]"
  end
  if n == 10 or n == 20 or n == 30 then
    return "`2" .. digit, "`b[`2 X4 `b]"
  end
  return "`c" .. digit, ""
end

local function isSleme(n)
  n = tonumber(n)
  if not n then
    return "", ""
  end
  local digit = tostring(floor(n / 10) + n % 10):sub(-1)
  if n == 19 or n == 28 then
    return "`20", "`b[`2 X5 `b]"
  end
  if n == 1 or n == 29 or n == 10 then
    return "`2" .. digit, "`b[`2 X3 `b]"
  end
  if SLEME_LOSE[n] then
    return "`4" .. digit, "`b[`4 LOSE `b]"
  end
  return "`c" .. digit, ""
end

local function isCeme(n)
  n = tonumber(n)
  if not n then
    return "", ""
  end
  local digit = tostring(floor(n / 10) + n % 10):sub(-1)
  if n == 19 or n == 28 or n == 0 then
    return "`20", "`b[`2 X4 `b]"
  end
  if CEME_X3[n] then
    return "`2" .. digit, "`b[`2 X3 `b]"
  end
  if CEME_HOST[n] then
    return "`4" .. digit, "`b[`2 HOST WIN `b]"
  end
  if CEME_LOSE[n] then
    return "`4" .. digit, "`b[`4 LOSE `b]"
  end
  return "`c" .. digit, ""
end

-- HOL (High or Low): jumlah 3 spin per player. 56-99 = HIGH, 1-54 = LOW,
-- 55 atau lebih dari 99 = LOSE. key = netid player (atau "0" untuk console).
local function isHOL(n, key)
  n = tonumber(n)
  key = key or "0"
  if not n then
    return "", ""
  end
  if n == 0 then
    X.hol[key] = nil
    return "`40", "`b[`4 LOSE `b]"
  end
  local list = X.hol[key] or {}
  list[#list + 1] = n
  if #list > 3 then
    table.remove(list, 1)
  end
  if #list == 3 then
    local sum = list[1] + list[2] + list[3]
    X.hol[key] = nil
    if sum == 55 or sum > 99 then
      return "`4" .. sum, "`b[`4 LOSE `b]"
    end
    if sum >= 56 then
      return "`2" .. sum, "`b[`2 HIGH `b]"
    end
    return "`4" .. sum, "`b[`4 LOW `b]"
  end
  X.hol[key] = list
  return "`c" .. n, "`0[" .. #list .. "/3`0]"
end

local GAMES = {
  reme  = {fn = isReme,  title = "REME",  help = "19/28/0 = X3   29/10/1 = LOSE"},
  leme  = {fn = isLeme,  title = "LEME",  help = "19/28/0 = X4   1/29/10 = X3   11/2/20/9/27/36/18 = LOSE"},
  qeme  = {fn = isQeme,  title = "QEME",  help = "0/x1 = LOSE   10/20/30 = X3"},
  lewa  = {fn = isLewa,  title = "LEWA",  help = "0 = LOSE   9/19/29 = X3   10/20/30 = X4"},
  sleme = {fn = isSleme, title = "SLEME", help = "19/28 = X5   1/29/10 = X3   0/2/3/9/11/12/18/20/21/27/30/36 = LOSE"},
  ceme  = {fn = isCeme,  title = "CEME",  help = "19/28/0 = X4   1/29/10/2/11/20 = X3   21/12/3/30 = HOST WIN   9/18/27/36 = LOSE"},
  hol   = {fn = isHOL,   title = "HOL",   help = "Jumlah 3 spin: 56-99 = HIGH   1-54 = LOW   55 atau 100+ = LOSE   (/holr = reset hitungan)"},
  all   = {fn = isReme,  title = "ALL",   help = "Tampilkan Reme + Leme + Qeme sekaligus"}
}

local function gameLabel(n, key)
  local g = GAMES[cfg.spin_mode]
  if not g then
    return ""
  end
  if cfg.spin_mode == "all" then
    if not n then
      return ""
    end
    local parts = {}
    for _, m in ipairs({"reme", "leme", "qeme"}) do
      local res, tag = GAMES[m].fn(n)
      parts[#parts + 1] = "`c" .. GAMES[m].title .. ": " .. res .. " " .. tag
    end
    return "`b[" .. table.concat(parts, "`b] [`b") .. "`b] `9(" .. tostring(n) .. ")"
  end
  local res, tag = g.fn(n, key)
  if tag ~= "" then
    if tag:find("X", 1, true) or tag:find("WIN", 1, true) or tag:find("HIGH", 1, true) then
      tag = tag .. " `w(lol)`0"
    elseif tag:find("LOSE", 1, true) or tag:find("LOW", 1, true) then
      tag = tag .. " `w(cry)`0"
    end
  end
  return string.format("`b[`c%s`b: %s`b] %s", g.title, res, tag)
end

-- nama mode yang aktif: "Reme", "Leme", "Qeme", atau ""
local function gameName()
  local g = GAMES[cfg.spin_mode]
  return g and g.title:sub(1, 1) .. g.title:sub(2):lower() or ""
end

-- setSpinMode(mode): mode = "" / "reme" / "leme" / "qeme". Mode lain otomatis dimatikan.
local function setSpinMode(mode)
  if mode ~= "" and not GAMES[mode] then
    return
  end
  cfg.spin_mode = mode
  if mode == "" then
    overlay("`4Disabled spin label")
    log("`wDisabled spin label")
  else
    local msg = "`2Enabled " .. gameName() .. " Spin"
    overlay(msg)
    log("`w" .. msg)
  end
end

-- toggleSpinMode(mode): kalau mode itu sedang aktif -> matikan, kalau tidak -> aktifkan.
local function toggleSpinMode(mode)
  if cfg.spin_mode == mode then
    setSpinMode("")
  else
    setSpinMode(mode)
  end
end


-- ================= FAST DROP LOCK =================
local DROP_DELAY, WEAR_DELAY, WAIT_TIMEOUT, POLL_INTERVAL = 100, 120, 2000, 50
local dropBusy = false

local function itemCount(id)
  if type(GetItemCount) ~= "function" then
    return nil            -- executor tidak punya GetItemCount: lewati pengecekan & konversi
  end
  local ok, n = pcall(GetItemCount, id)
  n = tonumber(n) or 0
  return ok and n or nil
end

local function dropRaw(id, count)
  pcall(SendPacket, 2, "action|dialog_return\ndialog_name|drop\nitem_drop|" .. id .. "|\nitem_count|" .. count)
end

-- ================= DROP CHAT =================
-- "XyrF dropped 1 Blue Gem Lock".
--   drop_chat        = hanya tampil di layar sendiri (OnConsoleMessage)
--   drop_chat_public = dikirim sebagai chat ke server, jadi semua player di world melihatnya.
-- Pesan publik digabung per jenis lock; beberapa drop dalam waktu singkat (mis. /wd = BGL + DL + WL)
-- menjadi satu pesan, dan jarak antar pesan minimum drop_chat_delay agar tidak kena rate limit chat.
local DROP_CHAT_MERGE = 400
local dropChatSilent = false          -- true saat host casino sedang membayar (jangan ikut chat game)
local dropPending = {}               -- [itemId] = jumlah yang menunggu dikirim
local dropLastSent, dropLastQueued = -math.huge, 0   -- pesan pertama tidak perlu menunggu delay

-- nama singkat untuk chat drop: WL / DL / BGL / Black
local DROP_CHAT_NAMES = {
  [ITEM.WORLD_LOCK]      = "WL",
  [ITEM.DIAMOND_LOCK]    = "DL",
  [ITEM.BLUE_GEM_LOCK]   = "BGL",
  [ITEM.BLACK_GEM_LOCK]  = "Black"
}

-- chat take memakai nama singkat HURUF BESAR: WL / DL / BGL / BLACK
-- (contoh pesan: "XyrF Collected 1 BLACK")
for id, name in pairs(DROP_CHAT_NAMES) do
  TAKE_NAMES[id] = name:upper()
end

local function dropChatAny()
  for _, cnt in pairs(dropPending) do
    if cnt > 0 then
      return true
    end
  end
  return false
end

local function dropChatFlush()
  local parts = {}
  for _, id in ipairs({ITEM.BLACK_GEM_LOCK, ITEM.BLUE_GEM_LOCK, ITEM.DIAMOND_LOCK, ITEM.WORLD_LOCK}) do
    local cnt = dropPending[id] or 0
    if cnt > 0 then
      parts[#parts + 1] = "`2" .. cnt .. " " .. (DROP_CHAT_NAMES[id] or ("item " .. id)) .. "``"
    end
    dropPending[id] = nil
  end
  for id in pairs(dropPending) do
    parts[#parts + 1] = "`2" .. dropPending[id] .. " " .. (DROP_CHAT_NAMES[id] or ("item " .. id)) .. "``"
    dropPending[id] = nil
  end
  if #parts == 0 then
    return
  end
  local me = localPlayer()
  local name = (me and me.name) and tostring(me.name) or "You"
  say("`o" .. name .. "`` dropped " .. table.concat(parts, ", "))
  dropLastSent = nowMs()
end

-- thread: tunggu jeda penggabungan + jeda minimum, lalu kirim
local function dropChatLoop()
  while true do
    if not cfg.drop_chat_public then
      dropPending = {}
      stopThread("dropchat")
      return
    end
    if dropChatAny() then
      local wait = math.max(
        (cfg.drop_chat_delay or 1500) - (nowMs() - dropLastSent),
        DROP_CHAT_MERGE - (nowMs() - dropLastQueued))
      if wait > 0 then
        Sleep(wait)
      else
        dropChatFlush()
      end
    end
    Sleep(40)
  end
end

function dropChat(id, count)
  if count <= 0 then
    return
  end
  if cfg.drop_chat_public and not dropChatSilent then
    dropPending[id] = (dropPending[id] or 0) + floor(count)
    dropLastQueued = nowMs()
    if not threads["dropchat"] then
      startThread("dropchat", dropChatLoop)
    end
  end
  if not cfg.drop_chat then
    return
  end
  local me = localPlayer()
  local name = (me and me.name) and tostring(me.name) or "You"
  local itemName = DROP_CHAT_NAMES[id] or ("item " .. id)
  local msg = "`o" .. name .. "`` dropped `2" .. count .. " " .. itemName .. "``"
  pcall(SendVariantList, {[0] = "OnConsoleMessage", [1] = msg}, -1)
end

-- ================= PUNCH VEND TO BUY =================
-- Saat aktif, memukul Vending Machine / DigiVend = langsung beli sebanyak
-- vend_amount tanpa dialog konfirmasi. Pukulan tidak dikirim ke server.
local VEND = {[2978] = true, [9268] = true}   -- Vending Machine, DigiVend
local vendLast = 0

-- item yang paling sering dijual vend (lock): dipakai menebak nama item hasil beli
-- lewat selisih inventory kalau nama item dari dialog vend tidak ketangkap.
local VEND_TRACK = {ITEM.WORLD_LOCK, ITEM.DIAMOND_LOCK, ITEM.BLUE_GEM_LOCK, ITEM.BLACK_GEM_LOCK}

-- v1.7.13: catat nama item yang dijual vend dari dialog vendnya (dipanggil hookVariant).
-- contoh teks dialog: "they're selling ``1 World Lock`` for ``100 World Locks`` each"
local function vendRememberItem(dlg)
  local plain = dlg:gsub("`.", "")
  local _, name = plain:match("selling%s+(%d+)%s+(.-)%s+for%s")
  if not name then
    name = dlg:match("selling%s*`%d+%s+([^`]+)`")
  end
  name = name and name:match("^%s*(.-)%s*$") or nil
  if name and name ~= "" then
    VEND.itemName = name
  end
end

-- v1.7.13: nama item dari selisih inventory sebelum/sesudah beli (WL/DL/BGL/Black)
local function vendDiffName(before)
  for _, id in ipairs(VEND_TRACK) do
    local b, a = before[id], itemCount(id)
    if b ~= nil and a ~= nil and a > b then
      if type(GetItemName) == "function" then
        local ok, nm = pcall(GetItemName, id)
        if ok and nm and nm ~= "" then
          return tostring(nm)
        end
      end
      return DROP_CHAT_NAMES[id] or ("Item " .. id)
    end
  end
  return nil
end

local function vendBuy(x, y)
  local ok, tile = pcall(GetTile, x, y)
  if not ok or type(tile) ~= "table" or not VEND[tile.fg] then
    return false
  end
  if VEND.sibuk then return true end          -- satu pembelian dalam satu waktu
  if nowMs() - vendLast < 1000 then return true end
  vendLast = nowMs()
  VEND.sibuk = true
  -- buka vend otomatis (tanpa wrench manual), lalu kirim pembelian
  RunThread(function()
    local berhasil, err = pcall(function()
      local p = GetLocal().pos
      VEND.sembunyi = true
      VEND.itemName = nil
      -- foto inventory sebelum beli (buat nama item di chat pembelian)
      local before = {}
      for _, id in ipairs(VEND_TRACK) do
        before[id] = itemCount(id)
      end
      SendPacketRaw(false, {type = 3, value = 32, px = x, py = y, x = p.x, y = p.y})
      Sleep(500)
      VEND.sembunyi = false
      SendPacket(2, "action|dialog_return\ndialog_name|vend_buyconfirm|\nx|" .. x .. "|\ny|" .. y .. "|\nbuyamount|" .. cfg.vend_amount .. "|\n")
      log("`2[Vend] `wKirim beli " .. cfg.vend_amount .. " di vend (" .. x .. ", " .. y .. ")")
      -- v1.7.13: chat pembelian (semua player lihat): "Berhasil Membeli <item> <jumlah>"
      if cfg.vend_chat then
        local nama = VEND.itemName
        if not nama then
          Sleep(600)                    -- tunggu inventory terupdate, tebak dari selisihnya
          nama = vendDiffName(before)
        end
        nama = nama or "Item"
        say("`2Berhasil Membeli `w" .. nama .. " `2" .. cfg.vend_amount)
        log("`2[Vend] `wBerhasil Membeli " .. nama .. " " .. cfg.vend_amount)
      end
      Sleep(700)
    end)
    VEND.sibuk, VEND.sembunyi = false, false
    if not berhasil then log("`4[Vend] Error: " .. tostring(err)) end
  end)
  return true
end

local function setVendBuy(on)
  cfg.vend_buy = on and true or false
  local msg = cfg.vend_buy and ("`2AKTIF`w, pukul vend = beli " .. cfg.vend_amount) or "`4NONAKTIF"
  log("`wPunch Vend to Buy: " .. msg .. " `w(chat pembelian: " .. stateText(cfg.vend_chat) .. ")")
  overlay(msg)
end

-- pakai item (memakai DL akan mengubah 100 WL -> 1 DL otomatis)
local function wear(id)
  pcall(SendPacketRaw, false, {type = 10, value = id})
end

local function breakBlack()        -- memakai Black Gem Lock -> 100 BGL
  wear(ITEM.BLACK_GEM_LOCK)
end

local function convertBGLtoBlack()   -- 100 BGL -> 1 Black Gem Lock
  pcall(SendPacket, 2, "action|dialog_return\ndialog_name|info_box\nbuttonClicked|make_bgl\n")
end

local function waitAmount(id, need, timeout)
  timeout = timeout or WAIT_TIMEOUT
  local waited = 0
  while waited < timeout do
    local n = itemCount(id)
    if n == nil or n >= need then
      return true
    end
    Sleep(POLL_INTERVAL)
    waited = waited + POLL_INTERVAL
  end
  local n = itemCount(id)
  return n == nil or n >= need
end

local function dropMsg(msg)
  log("`w" .. msg)
  overlay("`w" .. msg)
end

local function have(id, need)
  local n = itemCount(id)
  return n == nil or n >= need
end

-- pecah 1 lock besar sampai stok id >= need. prepare() memastikan ada lock sumber yang boleh dipakai.
local function breakUntil(id, need, prepare, useFn)
  local tries = 0
  while not have(id, need) and tries < 5 do
    if not prepare() then break end
    local before = itemCount(id) or 0
    useFn()
    waitAmount(id, before + 1)
    if (itemCount(id) or 0) <= before then break end
    tries = tries + 1
  end
  return have(id, need)
end

local function needBGL(n, keepBlack)
  return breakUntil(ITEM.BLUE_GEM_LOCK, n, function()
    return (itemCount(ITEM.BLACK_GEM_LOCK) or 0) > (keepBlack or 0)
  end, breakBlack)
end

local function needDL(n, keepBGL)
  return breakUntil(ITEM.DIAMOND_LOCK, n, function()
    return needBGL(keepBGL + 1)
  end, function() wear(ITEM.BLUE_GEM_LOCK) end)
end

local function needWL(n, keepDL, keepBGL)
  return breakUntil(ITEM.WORLD_LOCK, n, function()
    return needDL(keepDL + 1, keepBGL)
  end, function() wear(ITEM.DIAMOND_LOCK) end)
end

local function dropPart(id, count)
  if count <= 0 then
    return true
  end
  local before = itemCount(id)
  dropRaw(id, count)
  local waited = 0
  while before and waited < 1500 and (itemCount(id) or 0) > before - count do
    Sleep(POLL_INTERVAL)
    waited = waited + POLL_INTERVAL
  end
  if before and (itemCount(id) or 0) > before - count then
    dropMsg("`4Gagal drop item " .. id .. ", dihentikan")
    return false
  end
  dropChat(id, count)
  Sleep(DROP_DELAY)
  return true
end

-- kerangka bersama fast drop: satu drop dalam satu waktu, hasil dilaporkan ke done(sukses)
local function runDrop(job, done)
  RunThread(function()
    if dropBusy then
      dropMsg("`4Drop lain masih berjalan, coba lagi")
      if done then done(false) end
      return
    end
    dropBusy = true
    local ok, res = pcall(job)
    dropBusy = false
    if not ok then
      log("`4[drop] " .. tostring(res))
    end
    if done then done(ok and res == true) end
  end)
end

-- /wd <amt>  : drop World Lock (otomatis pecah BGL/DL menjadi WL)
local function dropWorldLock(amt, done)
  amt = floor(tonumber(amt) or 0)
  if amt <= 0 then
    dropMsg("`4Usage: /wd <jumlah WL>  (contoh /wd 250)")
    if done then done(false) end
    return
  end
  runDrop(function()
    local nBGL, nDL, nWL = floor(amt / 10000), floor(amt / 100) % 100, amt % 100
    if nBGL > 0 and not needBGL(nBGL) then
      dropMsg("`4BGL tidak cukup untuk drop " .. amt .. " WL")
      return false
    end
    if nDL > 0 and not needDL(nDL, nBGL) then
      dropMsg("`4DL tidak cukup untuk drop " .. amt .. " WL")
      return false
    end
    if nWL > 0 and not needWL(nWL, nDL, nBGL) then
      dropMsg("`4WL tidak cukup untuk drop " .. amt .. " WL")
      return false
    end
    local parts = {}
    for _, p in ipairs({{ITEM.BLUE_GEM_LOCK, nBGL, "BGL"}, {ITEM.DIAMOND_LOCK, nDL, "DL"}, {ITEM.WORLD_LOCK, nWL, "WL"}}) do
      if p[2] > 0 then
        if not dropPart(p[1], p[2]) then
          if #parts > 0 then dropMsg("`4Baru ter-drop: " .. table.concat(parts, " + ")) end
          return false
        end
        parts[#parts + 1] = p[2] .. " " .. p[3]
      end
    end
    dropMsg("`2DROPPED " .. amt .. " WL: `w" .. table.concat(parts, " + "))
    return true
  end, done)
end

-- /dd <amt>  : drop Diamond Lock (otomatis pecah BGL / Black)
local function dropDiamondLock(amt)
  amt = floor(tonumber(amt) or 0)
  if amt <= 0 then
    dropMsg("`4Usage: /dd <jumlah DL>  (contoh /dd 50)")
    return
  end
  runDrop(function()
    local nBGL, nDL = floor(amt / 100), amt % 100
    if nBGL > 0 and not needBGL(nBGL) then
      dropMsg("`4BGL tidak cukup untuk drop " .. amt .. " DL")
      return false
    end
    if nDL > 0 and not needDL(nDL, nBGL) then
      dropMsg("`4DL tidak cukup untuk drop " .. amt .. " DL")
      return false
    end
    local parts = {}
    if nBGL > 0 and dropPart(ITEM.BLUE_GEM_LOCK, nBGL) then parts[#parts + 1] = nBGL .. " BGL" end
    if nDL > 0 and dropPart(ITEM.DIAMOND_LOCK, nDL) then parts[#parts + 1] = nDL .. " DL" end
    dropMsg("`2DROPPED " .. amt .. " DL: `w" .. (#parts > 0 and table.concat(parts, " + ") or "0"))
  end)
end

-- /bd <amt>  : drop Blue Gem Lock (otomatis pecah Black Gem Lock)
local function dropBlueGemLock(amt)
  amt = floor(tonumber(amt) or 0)
  if amt <= 0 then
    dropMsg("`4Usage: /bd <jumlah BGL>  (contoh /bd 30)")
    return
  end
  RunThread(function()
    if dropBusy then return end
    dropBusy = true
    local ok, err = pcall(function()
      local nBlack, nBGL = floor(amt / 100), amt % 100
      local tries = 0
      while not have(ITEM.BLACK_GEM_LOCK, nBlack) and (itemCount(ITEM.BLUE_GEM_LOCK) or 0) >= 100 and tries < 50 do
        convertBGLtoBlack()
        waitAmount(ITEM.BLACK_GEM_LOCK, (itemCount(ITEM.BLACK_GEM_LOCK) or 0) + 1, 4500)
        tries = tries + 1
      end
      if nBlack > 0 and not have(ITEM.BLACK_GEM_LOCK, nBlack) then
        dropMsg("`4Black Gem Lock tidak cukup untuk drop " .. amt .. " BGL")
        return
      end
      if nBGL > 0 and not needBGL(nBGL, nBlack) then
        dropMsg("`4BGL tidak cukup untuk drop " .. amt .. " BGL")
        return
      end
      local parts = {}
      if nBlack > 0 and dropPart(ITEM.BLACK_GEM_LOCK, nBlack) then parts[#parts + 1] = nBlack .. " Black" end
      if nBGL > 0 and dropPart(ITEM.BLUE_GEM_LOCK, nBGL) then parts[#parts + 1] = nBGL .. " BGL" end
      dropMsg("`2DROPPED " .. amt .. " BGL: `w" .. (#parts > 0 and table.concat(parts, " + ") or "0"))
    end)
    dropBusy = false
    if not ok then
      log("`4[drop] " .. tostring(err))
    end
  end)
end

-- /bb <amt>  : drop Black Gem Lock (otomatis gabung 100 BGL -> 1 Black)
local function dropBlackLock(amt)
  amt = floor(tonumber(amt) or 0)
  if amt <= 0 then
    dropMsg("`4Usage: /bb <jumlah Black>  (contoh /bb 2)")
    return
  end
  RunThread(function()
    if dropBusy then return end
    dropBusy = true
    local ok, err = pcall(function()
      local tries = 0
      while not have(ITEM.BLACK_GEM_LOCK, amt) and (itemCount(ITEM.BLUE_GEM_LOCK) or 0) >= 100 and tries < 50 do
        convertBGLtoBlack()
        waitAmount(ITEM.BLACK_GEM_LOCK, (itemCount(ITEM.BLACK_GEM_LOCK) or 0) + 1, 4500)
        tries = tries + 1
      end
      if not have(ITEM.BLACK_GEM_LOCK, amt) then
        dropMsg("`4Black Gem Lock tidak cukup untuk drop " .. amt)
        return
      end
      if dropPart(ITEM.BLACK_GEM_LOCK, amt) then
        dropMsg("`2DROPPED " .. amt .. " Black Gem Lock")
      end
    end)
    dropBusy = false
    if not ok then
      log("`4[drop] " .. tostring(err))
    end
  end)
end

-- /da : drop semua lock dari inventory
local function dropAllLocks()
  RunThread(function()
    if dropBusy then return end
    dropBusy = true
    local ok, err = pcall(function()
      local list = {
        {ITEM.BLACK_GEM_LOCK, "Black"},
        {ITEM.BLUE_GEM_LOCK, "BGL"},
        {ITEM.DIAMOND_LOCK, "DL"},
        {ITEM.WORLD_LOCK, "WL"}
      }
      local parts, total = {}, 0
      for _, it in ipairs(list) do
        local n = itemCount(it[1])
        if n == nil then
          dropMsg("`4Drop All butuh GetItemCount, tidak tersedia di executor")
          return
        end
        if n > 0 then
          if not dropPart(it[1], n) then
            break
          end
          parts[#parts + 1] = n .. " " .. it[2]
          total = total + n
        end
      end
      if total == 0 then
        dropMsg("`4Tidak ada lock di inventory")
      else
        dropMsg("`2DROP ALL: `w" .. table.concat(parts, " + "))
      end
    end)
    dropBusy = false
    if not ok then
      log("`4[drop] " .. tostring(err))
    end
  end)
end

-- ================= HOST CASINO (BTK + BJ) =================
-- Setup dipakai bersama: tiap player punya 1 display box (tempat taruhan) dan
-- 3 tile chandelier.
--   BTK = pecahkan chandelier, gems terbanyak menang (seri = tiebreaker)
--   BJ  = total gems sedekat mungkin dengan 21 (ketik g = hit, s = stand)
-- Auto Host = bot menunggu taruhan cocok lalu otomatis mulai, cek gems, bayar.
-- Iklan host (host ad) otomatis dan berhenti sementara saat game berjalan.
local Host = (function()
local HOST_T, HOST_MAX_ROUNDS, HOST_PUNCH_TIME, HOST_CHOICE_TIME, HOST_MAX_REPLAYS = 21, 3, 60, 30, 3
local HOST_BREAK_TIME, HOST_TIE_BREAKS = 180, 3
local CHANDELIER, MAGPLANT, MAGPLANT_REMOTE, GEMS_ID = 340, 5638, 5640, 112
-- v1.7.3 (/idchand): ID chandelier bisa diganti (kalau chand di world bukan ID 340)
local function chandId()
  return floor(tonumber(cfg.chand_id) or CHANDELIER)
end
local WRENCH_ID = 32                      -- id item wrench (pukul tile lewat paket)
local PUNCH_ID = 18                       -- value paket pukul (type 3)

-- urutan penyimpanan posisi di config file
local HOST_POS_NAMES = {"p1box", "p1c1", "p1c2", "p1c3", "p2box", "p2c1", "p2c2", "p2c3", "home", "tax", "mag"}
local HOST_POS_LABEL = {
  p1box = "Box P1", p1c1 = "Chand P1 #1", p1c2 = "Chand P1 #2", p1c3 = "Chand P1 #3",
  p2box = "Box P2", p2c1 = "Chand P2 #1", p2c2 = "Chand P2 #2", p2c3 = "Chand P2 #3",
  home = "Home", tax = "Posisi Tax", mag = "Magplant"
}
-- setup terpandu: 8 pukulan pertama
local HOST_SETUP_STEPS = {"p1box", "p1c1", "p1c2", "p1c3", "p2box", "p2c1", "p2c2", "p2c3"}

local host = {
  mode = "",                -- "BTK" atau "BJ"
  setup = nil,              -- {step = n} setup terpandu, atau {name = "home"} satu posisi
  stats = {games = 0, tax_wl = 0, volume_wl = 0, refunds = 0},
  busy = false,             -- thread game sedang jalan (mulai sampai selesai)
  active = false,           -- game sedang berjalan
  phase = "",               -- BTK: place/break/check/drop  |  BJ: place/punch/choice/drop
  round = 0, choice = {}, standing = {}, auto_lose = nil,
  t1 = nil, t2 = nil, g1 = 0, g2 = 0,
  p1name = "P1", p2name = "P2", p1netid = nil, p2netid = nil,
  bet1 = 0, bet2 = 0, pot = 0,
  winner_determined = false, p1_won = false,
  collected = false, prevAP = nil,
  game_count = 0, breaks = 0, last_status = "",
  await_drop = false, drop_now = false, manual_check = false,
  auto_block_until = 0,
  -- magplant remote
  waiting_remote = false, remote_sent = false, got_remote_ack = false,
  mag_disabled_ack = false, taking_remote = false, target_mag = nil,
  last_remote_world = "", remote_empty = false
}
local hostLastPunch = 0
local hostConfirm = {}          -- konfirmasi dua klik untuk aksi berbahaya

local function hostSay(msg)
  say(TAG .. " `b[" .. host.mode .. "] `0" .. tostring(msg))
end

local function hostNote(msg, color)
  msg = tostring(msg)
  log("`w[Host] " .. msg)
  overlay((color or "`2") .. "[Host] `w" .. msg)
end

local function hostPos(name)
  local p = cfg.btk_pos and cfg.btk_pos[name]
  if p and tonumber(p.x) and tonumber(p.y) and not (p.x == 0 and p.y == 0) then
    return p
  end
  return nil
end

-- full = true butuh semua tile chandelier (BTK), false cukup box + chand #1 (BJ)
local function hostSetupComplete(full)
  local need = full and HOST_POS_NAMES or {"p1box", "p1c1", "p2box", "p2c1"}
  for i = 1, (full and 8 or #need) do
    if not hostPos(need[i]) then
      return false
    end
  end
  return true
end

-- posisi disimpan sebagai "x,y;x,y;..." urut sesuai HOST_POS_NAMES
local function hostEncodePos()
  local parts = {}
  for _, n in ipairs(HOST_POS_NAMES) do
    local p = cfg.btk_pos[n] or {x = 0, y = 0}
    parts[#parts + 1] = tostring(floor(tonumber(p.x) or 0)) .. "," .. tostring(floor(tonumber(p.y) or 0))
  end
  return table.concat(parts, ";")
end

local function hostDecodePos(str)
  cfg.btk_pos = cfg.btk_pos or {}
  local i = 0
  for pair in tostring(str or ""):gmatch("[^;]+") do
    i = i + 1
    local name = HOST_POS_NAMES[i]
    local x, y = pair:match("^(%-?%d+),(%-?%d+)$")
    if name and x then
      cfg.btk_pos[name] = {x = tonumber(x), y = tonumber(y)}
    end
  end
end

-- config lama (bj_pos = p1box, p1tile, p2box, p2tile, home) -> format baru
local function hostDecodeLegacyPos(str)
  local names = {"p1box", "p1c1", "p2box", "p2c1", "home"}
  local i = 0
  for pair in tostring(str or ""):gmatch("[^;]+") do
    i = i + 1
    local x, y = pair:match("^(%-?%d+),(%-?%d+)$")
    if names[i] and x then
      cfg.btk_pos[names[i]] = {x = tonumber(x), y = tonumber(y)}
    end
  end
end

-- konfirmasi dua klik dalam 5 detik (untuk drop / reset manual)
local function hostConfirmClick(id, label)
  local t = nowMs()
  local last = hostConfirm[id]
  if not last or t - last > 5000 then
    hostConfirm[id] = t
    overlay("`eKlik lagi untuk konfirmasi: `w" .. tostring(label or id))
    return false
  end
  hostConfirm[id] = nil
  return true
end

local function hostConfirmArmed(id)
  local last = hostConfirm[id]
  return last ~= nil and nowMs() - last <= 5000
end

-- ================= SIMPAN POSISI PLAYER (/pos1 /pos2) =================
-- Berdiri DI ATAS display box milik player itu, lalu ketik /pos1 (player 1) atau
-- /pos2 (player 2). Tata letak casino standar yang terbentuk otomatis:
--   [tile player] <- tile yang kamu pijak: pile taruhan jatuh di sini, /take
--                    mengambil dari sini, /win1 /win2 menjatuhkan bayaran di sini
--   [  box  ]     <- tile di bawah kaki kamu: display box (juga discan /take)
-- BTK: chand kiri + kanan dari tile player ikut tersimpan (p1c2 / p1c3).
-- Bentuk lain: /pos1 <x> <y> = koordinat tile di atas display box player 1.
local function hostSavePlayerPos(player, x, y)
  if host.busy or host.active then
    hostNote("Game sedang berjalan - tunggu selesai sebelum mengubah posisi", "`4")
    return false
  end
  player = (tonumber(player) == 2) and 2 or 1
  x, y = floor(tonumber(x) or -1), floor(tonumber(y) or -1)
  if x < 0 or y < 0 then
    hostNote("Tile tidak valid. Berdiri di atas display box player, atau ketik /pos" .. player .. " <x> <y>", "`4")
    return false
  end
  local chand = {x = x, y = y}        -- tile yang kamu pijak = tile chand (di atas box)
  local box = {x = x, y = y + 1}      -- tile di bawah kaki = display box (taruhan)
  local tiles = {chand, box}
  -- chand kiri / kanan (dipakai BTK): pastikan tile-nya benar-benar ada di world
  local function sideKnown(tx)
    if type(GetTile) ~= "function" then
      return true
    end
    local ok, t = pcall(GetTile, tx, y)
    return ok and t ~= nil
  end
  local leftOk, rightOk = x >= 1 and sideKnown(x - 1), sideKnown(x + 1)
  if leftOk then
    tiles[#tiles + 1] = {x = x - 1, y = y}
  end
  if rightOk then
    tiles[#tiles + 1] = {x = x + 1, y = y}
  end
  -- tile yang sama dengan posisi player lain membuat game kacau: tolak
  local other = player == 1 and {"p2box", "p2c1", "p2c2", "p2c3"} or {"p1box", "p1c1", "p1c2", "p1c3"}
  for _, n in ipairs(other) do
    local q = hostPos(n)
    if q then
      for _, t in ipairs(tiles) do
        if q.x == t.x and q.y == t.y then
          hostNote(string.format("Tile (%d, %d) sudah dipakai %s - pindahkan player %d atau set ulang player %s",
            t.x, t.y, HOST_POS_LABEL[n], player, tostring(player == 1 and 2 or 1)), "`4")
          return false
        end
      end
    end
  end
  -- home / tax / mag kalau ketimpa hanya jadi peringatan
  for _, n in ipairs({"home", "tax", "mag"}) do
    local q = hostPos(n)
    if q then
      for _, t in ipairs(tiles) do
        if q.x == t.x and q.y == t.y then
          log("`8[Host] Perhatian: tile (" .. t.x .. ", " .. t.y .. ") juga dipakai untuk " .. HOST_POS_LABEL[n])
        end
      end
    end
  end
  local p = player == 1 and "p1" or "p2"
  cfg.btk_pos[p .. "box"] = box
  cfg.btk_pos[p .. "c1"] = chand
  local extra = {}
  if leftOk then
    cfg.btk_pos[p .. "c2"] = {x = x - 1, y = y}
  else
    cfg.btk_pos[p .. "c2"] = nil      -- hapus posisi lama supaya tidak ada data basi
    extra[#extra + 1] = "chand kiri tidak tersimpan"
  end
  if rightOk then
    cfg.btk_pos[p .. "c3"] = {x = x + 1, y = y}
  else
    cfg.btk_pos[p .. "c3"] = nil
    extra[#extra + 1] = "chand kanan tidak tersimpan"
  end
  -- saran pemeriksaan: tile di bawah kaki seharusnya display box, bukan tile kosong
  if type(GetTile) == "function" then
    local ok, t = pcall(GetTile, x, y + 1)
    if ok and type(t) == "table" and tonumber(t.fg) == 0 then
      log("`8[Host] Perhatian: tile di bawah kamu (" .. x .. ", " .. (y + 1) .. ") kosong - seharusnya kamu berdiri di atas display box")
    end
  end
  local msg = string.format("Player %d: tile player (%d, %d), box (%d, %d)", player, chand.x, chand.y, box.x, box.y)
  if leftOk and rightOk then
    msg = msg .. string.format(", chand BTK (%d, %d) + (%d, %d)", x - 1, y, x + 1, y)
  end
  if #extra > 0 then
    msg = msg .. "  `8(" .. table.concat(extra, ", ") .. ")"
  end
  overlay("`2[Host] " .. msg)
  log("`2[Host] " .. msg .. "  (Simpan Config agar posisi tersimpan)")
  if hostSetupComplete(true) then
    log("`2[Host] Setup BTK & BJ lengkap - siap /btk, /bj, atau Auto Host")
  elseif hostSetupComplete(false) then
    log("`2[Host] Setup BJ lengkap - siap /bj atau Auto Host mode BJ")
  else
    local lagi = player == 1 and 2 or 1
    log("`8[Host] Lanjut: berdiri di atas display box player " .. lagi .. " lalu ketik /pos" .. lagi)
  end
  return true
end

-- /pos1 / /pos2 tanpa koordinat: pakai tile yang kamu pijak sekarang
local function hostSavePosFromSelf(player)
  local me = localPlayer()
  if not me or not me.pos then
    hostNote("Tidak bisa membaca posisi kamu - masuk world dulu", "`4")
    return false
  end
  return hostSavePlayerPos(player, floor(me.pos.x / 32), floor(me.pos.y / 32))
end

-- ================= TILE / OBJECT HELPERS =================
local LOCK_VALUE = {
  [ITEM.WORLD_LOCK] = 1, [ITEM.DIAMOND_LOCK] = 100,
  [ITEM.BLUE_GEM_LOCK] = 10000, [ITEM.BLACK_GEM_LOCK] = 1000000
}
local function hostTileEmpty(x, y)
  local ok, t = pcall(GetTile, x, y)
  return ok and t ~= nil and t.fg == 0
end

local function hostPlaceTile(x, y, id)
  pcall(SendPacketRaw, false, {type = 3, value = id, px = x, py = y, x = x * 32, y = y * 32})
end

local function hostWalk(x, y, delay)
  pcall(FindPath, x, y)
  Sleep(delay or 300)
end

local function hostGoHome()
  local h = hostPos("home")
  if h then
    hostWalk(h.x, h.y, 280)
  end
end

-- jalan ke tile sebelah target (kalau bisa), kalau tidak ke tile itu sendiri
local function hostWalkNear(x, y)
  local spots = {{x, y - 1}, {x - 1, y}, {x + 1, y}, {x, y + 1}, {x, y}}
  for i = 1, #spots do
    local sx, sy = spots[i][1], spots[i][2]
    if sx >= 0 and sy >= 0 then
      local okPath = true
      if type(CheckPath) == "function" then
        local ok, r = pcall(CheckPath, sx, sy)
        okPath = ok and r == true
      end
      if okPath then
        pcall(FindPath, sx, sy)
        return
      end
    end
  end
  pcall(FindPath, x, math.max(0, y - 1))
end

local function hostGemsIn(tiles)
  local ok, objs = pcall(GetObjectList)
  if not ok or type(objs) ~= "table" then
    return 0
  end
  local sum = 0
  for _, o in pairs(objs) do
    if o and o.pos and itemIdOf(o) == GEMS_ID then
      local ox, oy = floor(o.pos.x / 32), floor(o.pos.y / 32)
      for _, t in ipairs(tiles) do
        if t and ox == t.x and oy == t.y then
          sum = sum + (tonumber(o.amount) or tonumber(o.count) or 0)
          break
        end
      end
    end
  end
  return floor(sum)
end

-- nilai taruhan di sebuah tile (dalam WL)
local function hostBet(x, y)
  local ok, objs = pcall(GetObjectList)
  if not ok or type(objs) ~= "table" then
    return 0
  end
  local sum = 0
  for _, o in pairs(objs) do
    if o and o.pos and floor(o.pos.x / 32) == x and floor(o.pos.y / 32) == y then
      sum = sum + (LOCK_VALUE[itemIdOf(o) or -1] or 0) * (tonumber(o.count) or tonumber(o.amount) or 0)
    end
  end
  return sum
end

-- ambil semua object di tile (mengambil taruhan dari display box)
local function hostCollectTile(x, y)
  local ok, objs = pcall(GetObjectList)
  if not ok or type(objs) ~= "table" then
    return
  end
  for _, o in pairs(objs) do
    if o and o.pos and o.oid and floor(o.pos.x / 32) == x and floor(o.pos.y / 32) == y then
      bypassPickup = true
      pcall(SendPacketRaw, false, {type = 11, value = o.oid, x = o.pos.x, y = o.pos.y})
      bypassPickup = false
      Sleep(60)
    end
  end
end

-- player lain terdekat dari tile (maks 4 tile)
local function hostPlayerNear(x, y)
  local ok, list = pcall(GetPlayerList)
  if not ok or type(list) ~= "table" then
    return nil, "?"
  end
  local me = localPlayer()
  local myNet = me and tonumber(me.netid) or -1
  local bestNet, bestName, bestD = nil, "?", 5
  for _, p in pairs(list) do
    local netid = tonumber(p.netid)
    if p and p.pos and netid and netid ~= myNet then
      local d = math.max(abs(floor(p.pos.x / 32) - x), abs(floor(p.pos.y / 32) - y))
      if d < bestD then
        bestD, bestNet, bestName = d, netid, tostring(p.name or "?")
      end
    end
  end
  return bestNet, bestName
end

-- total WL di inventory host (nil kalau GetItemCount tidak tersedia)
local function hostBackpackWL()
  if type(GetItemCount) ~= "function" then
    return nil
  end
  return (itemCount(ITEM.BLACK_GEM_LOCK) or 0) * 1000000
    + (itemCount(ITEM.BLUE_GEM_LOCK) or 0) * 10000
    + (itemCount(ITEM.DIAMOND_LOCK) or 0) * 100
    + (itemCount(ITEM.WORLD_LOCK) or 0)
end

-- format WL menjadi "1 Black 2 BGL 3 DL 4 WL"
local function hostFmtWL(wl)
  wl = floor(tonumber(wl) or 0)
  if wl <= 0 then
    return "0 WL"
  end
  local parts = {}
  local black = floor(wl / 1000000)
  local bgl = floor(wl % 1000000 / 10000)
  local dl = floor(wl % 10000 / 100)
  local w = wl % 100
  if black > 0 then parts[#parts + 1] = black .. " Black" end
  if bgl > 0 then parts[#parts + 1] = bgl .. " BGL" end
  if dl > 0 then parts[#parts + 1] = dl .. " DL" end
  if w > 0 then parts[#parts + 1] = w .. " WL" end
  return table.concat(parts, " ")
end

-- ================= MAGPLANT REMOTE =================
-- cari magplant 5000: posisi tersimpan dulu, kalau tidak ada cari yang terdekat
local function hostFindMagplant(exX, exY)
  local mag = hostPos("mag")
  if mag and not (exX and mag.x == exX and mag.y == exY) then
    local ok, t = pcall(GetTile, mag.x, mag.y)
    if ok and t and t.fg == MAGPLANT then
      return {x = mag.x, y = mag.y, source = "saved"}
    end
  end
  local ok, tiles = pcall(GetTiles)
  if not ok or type(tiles) ~= "table" then
    return nil
  end
  local me = localPlayer()
  local mx = me and me.pos and floor(me.pos.x / 32) or 0
  local my = me and me.pos and floor(me.pos.y / 32) or 0
  local best, bestD = nil, math.huge
  for _, t in pairs(tiles) do
    if t and t.fg == MAGPLANT and t.x and t.y and not (exX and t.x == exX and t.y == exY) then
      local d = abs(t.x - mx) + abs(t.y - my)
      if d < bestD then
        bestD = d
        best = {x = t.x, y = t.y, source = "auto"}
      end
    end
  end
  return best
end

-- ambil remote dari magplant. strict = true -> jangan cari magplant lain.
-- dialog magplant dan bubble "You received a MAGPLANT 5000 Remote" ditangani hookVariant.
local function hostTakeRemoteSync(goHome, exX, exY, strict)
  if host.taking_remote then
    return false
  end
  local mag = hostFindMagplant(exX, exY)
  if not mag then
    hostNote("Magplant 5000 (5638) tidak ditemukan di world", "`4")
    return false
  end
  host.taking_remote = true
  host.target_mag = mag
  host.waiting_remote = true
  host.remote_sent, host.got_remote_ack, host.mag_disabled_ack = false, false, false
  local hadRemote = (itemCount(MAGPLANT_REMOTE) or 0) > 0
  overlay("`e[Host] Ambil remote dari Magplant (" .. mag.x .. ", " .. mag.y .. ")")
  hostWalkNear(mag.x, mag.y)
  Sleep(260)
  local me = localPlayer()
  pcall(SendPacketRaw, false, {
    type = 3, value = WRENCH_ID, px = mag.x, py = mag.y,
    x = me and me.pos and me.pos.x or mag.x * 32,
    y = me and me.pos and me.pos.y or mag.y * 32
  })
  local waited = 0
  while waited < 900 and not host.remote_sent and not host.mag_disabled_ack do
    Sleep(100)
    waited = waited + 100
  end
  if not host.remote_sent and not host.mag_disabled_ack then
    -- dialog tidak tertangkap hook: kirim langsung
    host.waiting_remote = false
    pcall(SendPacket, 2, "action|dialog_return\ndialog_name|magplant_edit\nx|" .. mag.x .. "|\ny|" .. mag.y .. "|\nbuttonClicked|getRemote\n")
    host.remote_sent = true
  end
  waited = 0
  local limit = hadRemote and 1300 or 2000
  while waited < limit and not host.got_remote_ack and not host.mag_disabled_ack do
    if not hadRemote and (itemCount(MAGPLANT_REMOTE) or 0) > 0 then
      host.got_remote_ack = true
      break
    end
    Sleep(120)
    waited = waited + 120
  end
  host.waiting_remote = false
  host.taking_remote = false
  if host.mag_disabled_ack then
    host.remote_empty = true
    if strict then
      hostNote("Magplant di (" .. mag.x .. ", " .. mag.y .. ") mati / kosong", "`4")
      return false
    end
    log("`8[Host] Magplant (" .. mag.x .. ", " .. mag.y .. ") kosong/mati, coba magplant lain...")
    return hostTakeRemoteSync(goHome, mag.x, mag.y, true)
  end
  local okRemote = host.got_remote_ack or (itemCount(MAGPLANT_REMOTE) or 0) > 0
  if not okRemote then
    hostNote("Gagal mengambil Magplant Remote", "`4")
  else
    host.remote_empty = false
    local w = currentWorld()
    if w ~= "-" then
      host.last_remote_world = w:upper()
    end
    hostNote("Magplant Remote didapat dari (" .. mag.x .. ", " .. mag.y .. ")", "`2")
  end
  if goHome then
    hostGoHome()
  end
  return okRemote
end

local function hostTakeRemote()
  if host.taking_remote then
    overlay("`e[Host] Sedang mengambil remote...")
    return
  end
  RunThread(function()
    local ok, err = pcall(hostTakeRemoteSync, true)
    if not ok then
      host.taking_remote, host.waiting_remote = false, false
      log("`4[Host] error ambil remote: " .. tostring(err))
    end
  end)
end

-- pastikan ada remote / chandelier sebelum game. needTiles = jumlah chandelier yang ditaruh
local function hostEnsureSupplies(needTiles)
  if type(GetItemCount) ~= "function" then
    return true
  end
  local src = cfg.btk_chand_source or "auto"
  local nR, nC = itemCount(MAGPLANT_REMOTE) or 0, itemCount(chandId()) or 0
  if src ~= "chandelier" and cfg.btk_auto_take_remote then
    local wantRemote = src == "magplant" or nR > 0 or nC < needTiles
    local world = currentWorld():upper()
    local worldChanged = host.last_remote_world ~= "" and world ~= "-" and host.last_remote_world ~= world
    local need = nR == 0 or host.remote_empty or (nR > 0 and worldChanged)
    if wantRemote and need and hostFindMagplant() then
      hostTakeRemoteSync(false)
    end
  end
  return (itemCount(MAGPLANT_REMOTE) or 0) > 0 or (itemCount(chandId()) or 0) > 0
end

-- taruh chandelier / remote di tile (kalau ada stok). false = gagal.
local function hostPlaceChandelier(x, y)
  hostWalk(x, y, 240)
  local src = cfg.btk_chand_source or "auto"
  local useRemote = src ~= "chandelier"
  if useRemote then
    local nR = itemCount(MAGPLANT_REMOTE)
    if nR ~= nil and nR <= 0 then
      useRemote = false
    end
  end
  if not useRemote then
    local nC = itemCount(chandId())
    if nC ~= nil and nC <= 0 then
      return false
    end
    hostPlaceTile(x, y, chandId())
    Sleep(230)
    return true
  end
  host.remote_empty = false
  hostPlaceTile(x, y, MAGPLANT_REMOTE)
  Sleep(230)
  -- magplant kosong: ambil remote dari magplant lain lalu ulangi
  if host.remote_empty and cfg.btk_auto_take_remote and src ~= "chandelier" then
    local tm = host.target_mag
    if not hostTakeRemoteSync(false, tm and tm.x, tm and tm.y, false) then
      local nC = itemCount(chandId())
      if nC ~= nil and nC <= 0 then
        return false
      end
      hostWalk(x, y, 240)
      hostPlaceTile(x, y, chandId())
      Sleep(230)
      return true
    end
    hostWalk(x, y, 240)
    hostPlaceTile(x, y, MAGPLANT_REMOTE)
    Sleep(230)
  end
  return true
end

-- taruh chandelier untuk pemain yang belum stand, lalu pulang dan tunggu tile terisi
local function hostPlaceFor(need1, need2)
  local t1, t2 = host.t1, host.t2
  if need1 and hostTileEmpty(t1.x, t1.y) then
    hostPlaceChandelier(t1.x, t1.y)
  end
  if need2 and hostTileEmpty(t2.x, t2.y) then
    hostPlaceChandelier(t2.x, t2.y)
  end
  hostGoHome()
  local function ready()
    return not ((need1 and hostTileEmpty(t1.x, t1.y)) or (need2 and hostTileEmpty(t2.x, t2.y)))
  end
  local waited = 0
  while waited < 5000 and host.active and not ready() do
    Sleep(250)
    waited = waited + 250
  end
  return ready()
end

-- ================= BET / STATUS =================
-- cek batas taruhan (DL). 0 = tanpa batas
local function hostBetAllowed(bet)
  local dl = bet / 100
  local minB, maxB = tonumber(cfg.btk_min_bet_dl) or 0, tonumber(cfg.btk_max_bet_dl) or 0
  if minB > 0 and dl < minB then
    return false, string.format("`4Taruhan terlalu kecil! Minimal `2%s DL `4(taruhan: %.2f DL)", tostring(minB), dl)
  end
  if maxB > 0 and dl > maxB then
    return false, string.format("`4Taruhan terlalu besar! Maksimal `2%s DL `4(taruhan: %.2f DL)", tostring(maxB), dl)
  end
  return true
end

local function hostTaxOf(total)
  local tax = floor(total * (tonumber(cfg.bj_tax) or 5) / 100 + 0.5)
  if tax < 0 then tax = 0 end
  if tax > total then tax = total end
  return tax, total - tax
end

-- teks status singkat untuk UI
local function hostStatusText()
  if host.busy or host.active then
    local phase = host.phase
    local st = "Berjalan"
    if phase == "waitbet" then
      st = "Menunggu taruhan P1 & P2 (Start Host)"
    elseif phase == "take" then
      st = "Mengambil taruhan..."
    elseif phase == "place" then
      st = "Menaruh chandelier..."
    elseif phase == "break" then
      st = "Menunggu chandelier dipecahkan"
    elseif phase == "punch" then
      st = "Menunggu pemain memukul"
    elseif phase == "choice" then
      st = "Menunggu g / s"
    elseif phase == "check" then
      st = "Menghitung gems..."
    elseif phase == "drop" then
      st = "Menunggu Drop Pemenang (/btk drop)"
    end
    return string.format("%s game #%d - ronde %d: %s", host.mode, host.game_count, host.round, st)
  end
  local b1, b2 = ui.hostP1 or 0, ui.hostP2 or 0
  if b1 > 0 and b1 == b2 then
    return string.format("Taruhan cocok: %.2f DL - siap dimulai", b1 * 2 / 100)
  elseif b1 > 0 or b2 > 0 then
    return string.format("Menunggu taruhan: P1 %.2f DL | P2 %.2f DL", b1 / 100, b2 / 100)
  end
  return "Idle - menunggu taruhan di display box"
end

-- ================= GAME FLOW =================
local LOCK_VALUE = {
  [ITEM.WORLD_LOCK] = 1, [ITEM.DIAMOND_LOCK] = 100,
  [ITEM.BLUE_GEM_LOCK] = 10000, [ITEM.BLACK_GEM_LOCK] = 1000000
}

local function hostRecord(winner, taxWl)
  host.stats.games = host.stats.games + 1
  if winner == "refund" then
    host.stats.refunds = host.stats.refunds + 1
  else
    host.stats.tax_wl = host.stats.tax_wl + floor(taxWl or 0)
    host.stats.volume_wl = host.stats.volume_wl + floor(host.pot or 0)
  end
end

-- true hanya kalau drop benar-benar berhasil
local function hostWaitDrop(amount)
  local waited = 0
  while dropBusy and waited < 20000 do
    Sleep(250)
    waited = waited + 250
  end
  dropChatSilent = true            -- pembayaran host tidak ikut ke chat publik (bentrok dengan chat game)
  local result = nil
  dropWorldLock(amount, function(ok) result = ok end)
  waited = 0
  while result == nil and waited < 30000 do
    Sleep(250)
    waited = waited + 250
  end
  dropChatSilent = false
  Sleep(600)
  return result == true
end

-- kembalikan taruhan masing-masing pemain ke box-nya
local function hostRefund()
  local P = cfg.btk_pos
  host.needClear = true          -- Auto Host menunggu kedua box kosong dulu
  hostSay("`9Mengembalikan taruhan kedua player")
  for _, r in ipairs({{host.bet1, P.p1box, host.p1name}, {host.bet2, P.p2box, host.p2name}}) do
    if r[1] > 0 and r[2] and r[2].x ~= 0 then
      hostWalk(r[2].x, r[2].y, 450)
      if not hostWaitDrop(r[1]) then
        hostSay("`4Refund " .. r[3] .. " gagal (" .. hostFmtWL(r[1]) .. "), host kembalikan manual")
      end
    end
  end
  hostRecord("refund", 0)
  hostGoHome()
end

-- bayar pemenang di box-nya, lalu 50% tax ke posisi tax (kalau diset)
local function hostPay(p1Won)
  local total = host.pot or 0
  local tax, pay = hostTaxOf(total)
  local name = p1Won and host.p1name or host.p2name
  local box = p1Won and cfg.btk_pos.p1box or cfg.btk_pos.p2box
  local other = p1Won and cfg.btk_pos.p2box or cfg.btk_pos.p1box
  if pay <= 0 then
    hostSay("`9Taruhan habis oleh tax")
    hostRecord(p1Won and "P1" or "P2", tax)
    return true
  end
  local bp = hostBackpackWL()
  if bp ~= nil and bp < pay then
    hostSay("`4Saldo host tidak cukup untuk membayar " .. hostFmtWL(pay) .. "! (ada " .. hostFmtWL(bp) .. ")")
    log("`4[Host] Saldo kurang: butuh " .. pay .. " WL, ada " .. bp .. " WL")
    return false
  end
  hostWalk(box.x, box.y, 480)
  local faceLeft = box.x < other.x
  pcall(SetFacingLeft, faceLeft)
  pcall(SendPacketRaw, false, {type = 0, state = faceLeft and 48 or 32, x = box.x * 32, y = box.y * 32})
  Sleep(260)
  if not hostWaitDrop(pay) then
    return false
  end
  hostSay("`2" .. name .. " `0menang `2" .. hostFmtWL(pay) .. " `0(tax " .. cfg.bj_tax .. "% = " .. hostFmtWL(tax) .. ")")
  hostRecord(p1Won and "P1" or "P2", tax)
  Sleep(400)
  local half = floor(tax / 2)
  local taxPos = hostPos("tax")
  if taxPos and half > 0 then
    hostWalk(taxPos.x, taxPos.y, 300)
    if hostWaitDrop(half) then
      log("`2[Host] Tax " .. hostFmtWL(half) .. " (50%) dijatuhkan di posisi tax")
    else
      log("`4[Host] Drop tax gagal")
    end
  end
  hostGoHome()
  return true
end

local function hostFinish()
  if host.prevAP ~= nil then
    cfg.anti_pickup = host.prevAP
    host.prevAP = nil
  end
  host.active = false
  host.busy = false
  host.phase = ""
  host.await_drop = false
  host.drop_now = false
  host.manual_check = false
  host.auto_lose = nil
  host.paying = false
  host.taking_remote, host.waiting_remote = false, false
  ui.hostBusy = false
  dropChatSilent = false
end

-- Auto Host: langsung lanjut. Manual: tunggu /btk drop (atau /btk stop = refund)
local function hostAwaitDrop()
  if cfg.host_auto then
    return true
  end
  host.await_drop = true
  host.phase = "drop"
  hostSay("`9Pemenang sudah ditentukan - host ketik `2/btk drop `9untuk membayar, `4/btk stop `9untuk mengembalikan taruhan")
  while host.active and not host.drop_now and not cfg.host_auto do
    Sleep(200)
  end
  host.await_drop = false
  host.drop_now = false
  return host.active
end

-- tunggu sampai semua tile kosong (chandelier hancur). true = semua hancur, false = waktu habis
local function btkWaitBroken(tiles, limit)
  local start = nowMs()
  local secs, lastWarn = 0, -100
  while host.active do
    local left = 0
    for _, t in ipairs(tiles) do
      if not hostTileEmpty(t.x, t.y) then
        left = left + 1
      end
    end
    if left == 0 or host.manual_check then
      host.manual_check = false
      return left == 0
    end
    if secs >= limit then
      return false
    end
    if secs == limit - 30 then
      hostSay(string.format("`9Waktu habis dalam `4%d detik`9, masih ada `e%d`9 chandelier", limit - secs, left))
    elseif secs > 0 and secs % 30 == 0 and secs - lastWarn >= 30 then
      lastWarn = secs
      hostSay(string.format("`9Masih ada `e%d`9 chandelier tersisa `8(%ds)", left, limit - secs))
    end
    Sleep(1000)
    secs = secs + 1
  end
  return false
end

-- hitung gems dan tentukan pemenang. Hasil: "left", "right", "refund", "stop"
local function btkJudge(base1, base2)
  local P = cfg.btk_pos
  host.phase = "check"
  local g1 = math.max(0, hostGemsIn({P.p1c1, P.p1c2, P.p1c3}) - base1)
  local g2 = math.max(0, hostGemsIn({P.p2c1, P.p2c2, P.p2c3}) - base2)
  host.g1, host.g2 = g1, g2
  if g1 == g2 then
    if host.breaks >= HOST_TIE_BREAKS then
      hostSay("`9Masih seri setelah " .. HOST_TIE_BREAKS .. " tiebreaker - taruhan dikembalikan")
      return "refund"
    end
    host.breaks = host.breaks + 1
    hostSay(string.format("`0%s `2%d `0- `2%d `0%s  `9SERI! Tiebreaker %d/%d - pecahkan chandelier tambahan",
      host.p1name, g1, g2, host.p2name, host.breaks, HOST_TIE_BREAKS))
    Sleep(800)
    host.phase = "break"
    local tie = {P.p1c1, P.p2c1}
    if not hostPlaceChandelier(P.p1c1.x, P.p1c1.y) or not hostPlaceChandelier(P.p2c1.x, P.p2c1.y) then
      hostSay("`4Gagal menaruh chandelier tiebreaker (Remote / Chandelier habis?)")
      return "refund"
    end
    hostGoHome()
    if not btkWaitBroken(tie, HOST_BREAK_TIME) then
      hostSay("`9Waktu tiebreaker habis!")
    end
    if not host.active then
      return "stop"
    end
    Sleep(1500)
    return btkJudge(base1, base2)
  end
  host.winner_determined = true
  host.p1_won = g1 > g2
  hostSay(string.format("`0%s `2%d `0- `2%d `0%s  `c%s `2MENANG!", host.p1name, g1, g2, host.p2name, g1 > g2 and host.p1name or host.p2name))
  return g1 > g2 and "left" or "right"
end

local function btkRun()
  local P = cfg.btk_pos
  local tiles = {P.p1c1, P.p1c2, P.p1c3, P.p2c1, P.p2c2, P.p2c3}
  host.phase = "place"
  local base1 = hostGemsIn({P.p1c1, P.p1c2, P.p1c3})
  local base2 = hostGemsIn({P.p2c1, P.p2c2, P.p2c3})
  local baseTile = {}
  for i, t in ipairs(tiles) do
    baseTile[i] = hostGemsIn({t})
  end
  for _, t in ipairs(tiles) do
    if not host.active then
      return "stop"
    end
    if not hostPlaceChandelier(t.x, t.y) then
      hostSay("`4Gagal menaruh chandelier (tidak ada Remote 5640 / Chandelier 340?)")
      return "refund"
    end
  end
  hostGoHome()
  -- pastikan semua chandelier benar-benar terpasang (atau sudah dipecahkan = gems bertambah)
  local waited, missing = 0, true
  while missing and waited <= 5000 and host.active do
    missing = false
    for i, t in ipairs(tiles) do
      if hostTileEmpty(t.x, t.y) and hostGemsIn({t}) <= baseTile[i] then
        missing = true
      end
    end
    if missing then
      Sleep(250)
      waited = waited + 250
    end
  end
  if not host.active then
    return "stop"
  end
  if missing then
    hostSay("`4Ada chandelier yang gagal terpasang - game dibatalkan")
    return "refund"
  end
  host.phase = "break"
  hostSay(string.format("`2GO! `9Pecahkan chandelier kalian sekarang! `8(%d detik)", HOST_BREAK_TIME))
  if not btkWaitBroken(tiles, HOST_BREAK_TIME) then
    hostSay("`9Waktu habis! Menghitung gems...")
  end
  if not host.active then
    return "stop"
  end
  Sleep(1500)     -- beri waktu gems terakhir jatuh
  local res = btkJudge(base1, base2)
  if res ~= "left" and res ~= "right" then
    return res
  end
  if not hostAwaitDrop() then
    return "stop"
  end
  return res
end

-- "left" = P1 menang, "right" = P2 menang, "draw", atau nil (belum ditentukan)
local function hostJudge(a, b, force)
  if (a > HOST_T and b > HOST_T) or (a == HOST_T and b == HOST_T) then
    return "draw"
  end
  if a == HOST_T or b > HOST_T then
    if b ~= HOST_T or a == HOST_T then
      return "left"
    end
    return "right"
  end
  if b == HOST_T or a > HOST_T then
    return "right"
  end
  if not force then
    return nil
  end
  if a > b then
    return "left"
  elseif a < b then
    return "right"
  end
  return "draw"
end

local function hostOnTalk(netid, txt)
  if not host.active or host.mode ~= "BJ" or host.phase ~= "choice" then
    return
  end
  local word = tostring(txt or ""):gsub("`.", ""):gsub("^%s+", ""):gsub("%s+$", ""):lower()
  if word ~= "g" and word ~= "s" then
    return
  end
  if tonumber(netid) == host.p1netid and not host.choice.left and not host.standing.left then
    host.choice.left = word
  elseif tonumber(netid) == host.p2netid and not host.choice.right and not host.standing.right then
    host.choice.right = word
  end
end

local function bjRun()
  local t1, t2 = host.t1, host.t2
  for hand = 0, HOST_MAX_REPLAYS do
    local base1, base2 = hostGemsIn({t1}), hostGemsIn({t2})   -- tiap hand mulai dari 0
    if not host.active then
      return "stop"
    end
    if hand > 0 then
      hostSay("`9DRAW `0- ulangi hand (" .. hand .. "/" .. HOST_MAX_REPLAYS .. ")")
      Sleep(600)
    end
    local stand = {left = false, right = false}
    local result, g1, g2 = nil, 0, 0
    for round = 1, HOST_MAX_ROUNDS do
      if not host.active then
        return "stop"
      end
      host.round = round
      host.standing = {left = stand.left, right = stand.right}
      local need1, need2 = not stand.left, not stand.right
      local function pending()
        return (need1 and not hostTileEmpty(t1.x, t1.y)) or (need2 and not hostTileEmpty(t2.x, t2.y))
      end
      host.phase = "place"
      if not hostPlaceFor(need1, need2) then
        hostSay("`4Gagal menaruh chandelier (tidak ada Remote 5640 / Chandelier 340?)")
        result = "refund"
        break
      end
      host.phase = "punch"
      hostSay(string.format("`9Round %d `0- pukul chandelier kalian! `8(%ds)", round, HOST_PUNCH_TIME))
      local waited = 0
      while waited < HOST_PUNCH_TIME and host.active and pending() do
        Sleep(1000)
        waited = waited + 1
        if waited % 15 == 0 and waited < HOST_PUNCH_TIME and host.active and pending() then
          hostSay(string.format("`9Round %d `0- `4%ds `0lagi untuk memukul", round, HOST_PUNCH_TIME - waited))
        end
      end
      host.phase = ""
      if not host.active then
        return "stop"
      end
      Sleep(800)
      g1 = math.max(0, hostGemsIn({t1}) - base1)
      g2 = math.max(0, hostGemsIn({t2}) - base2)
      host.g1, host.g2 = g1, g2
      local still1 = need1 and not hostTileEmpty(t1.x, t1.y)   -- chandelier masih ada = belum dipukul
      local still2 = need2 and not hostTileEmpty(t2.x, t2.y)
      if still1 and not still2 then
        hostSay("`4" .. host.p1name .. " tidak memukul `0- " .. host.p2name .. " `2AUTO WIN")
        result = "right"
        break
      elseif still2 and not still1 then
        hostSay("`4" .. host.p2name .. " tidak memukul `0- " .. host.p1name .. " `2AUTO WIN")
        result = "left"
        break
      elseif still1 and still2 then
        hostSay("`4Tidak ada yang memukul")
        result = round == 1 and "refund" or hostJudge(g1, g2, true)
        break
      end
      hostSay(string.format("`0%s `2%d `0- `2%d `0%s  `8(target %d)", host.p1name, g1, g2, host.p2name, HOST_T))
      result = hostJudge(g1, g2, round == HOST_MAX_ROUNDS)
      if result then
        break
      end
      host.choice = {}
      if g1 ~= g2 then
        local c1, c2 = not stand.left, not stand.right
        host.phase = "choice"
        hostSay(string.format("`0Ketik `2g `0(hit) atau `4s `0(stand) `8(%ds)", HOST_CHOICE_TIME))
        local cw = 0
        while cw < HOST_CHOICE_TIME and host.active and ((c1 and not host.choice.left) or (c2 and not host.choice.right)) do
          Sleep(1000)
          cw = cw + 1
        end
        host.phase = ""
        if not host.active then
          return "stop"
        end
      else
        host.choice.left, host.choice.right = "g", "g"
        hostSay("`9Seri `0- keduanya hit")
      end
      if not stand.left then
        stand.left = host.choice.left ~= "g"
      end
      if not stand.right then
        stand.right = host.choice.right ~= "g"
      end
      host.standing = {left = stand.left, right = stand.right}
      hostSay(string.format("`0%s: %s  `0%s: %s", host.p1name, stand.left and "`4STAND" or "`2HIT", host.p2name, stand.right and "`4STAND" or "`2HIT"))
      if stand.left and stand.right then
        result = hostJudge(g1, g2, true)
        break
      end
    end
    if not host.active then
      return "stop"
    end
    if result == "refund" then
      return "refund"
    end
    if result == "left" or result == "right" then
      host.winner_determined = true
      host.p1_won = result == "left"
      hostSay("`2" .. (result == "left" and host.p1name or host.p2name) .. " MENANG! `0(" .. g1 .. " vs " .. g2 .. ")")
      Sleep(600)
      if not hostAwaitDrop() then
        return "stop"
      end
      return result
    end
  end
  hostSay("`9Terlalu banyak seri")
  return "refund"
end

-- mulai game. quiet = true (dari Auto Host): gagal syarat tidak diumumkan ke chat.
-- return true kalau game dimulai
local function hostStart(mode, quiet)
  if host.busy or host.active then
    if not quiet then overlay("`4[Host] Game sedang berjalan") end
    return false
  end
  mode = string.upper(tostring(mode or "BTK"))
  if mode ~= "BTK" and mode ~= "BJ" then
    overlay("`4[Host] Mode tidak dikenal: " .. mode .. " (BTK / BJ)")
    return false
  end
  if not hostSetupComplete(mode == "BTK") then
    if not quiet then
      overlay("`4[Host] Setup belum lengkap: /btkset lalu pukul tile")
      log("`4[Host] Setup belum lengkap. /btkset = setup terpandu 8 tile, lalu /btkset home / tax / mag")
    end
    return false
  end
  local P = cfg.btk_pos
  local bet1, bet2 = hostBet(P.p1box.x, P.p1box.y), hostBet(P.p2box.x, P.p2box.y)
  if bet1 <= 0 or bet2 <= 0 then
    if not quiet then hostSay("`4Kedua player harus drop taruhan di display box masing-masing!") end
    return false
  end
  if bet1 ~= bet2 then
    if not quiet then
      hostSay(string.format("`4Taruhan tidak sama! P1: `1%.2f DL`4, P2: `1%.2f DL", bet1 / 100, bet2 / 100))
    end
    return false
  end
  local okBet, msgBet = hostBetAllowed(bet1)
  if not okBet then
    if not quiet then hostSay(msgBet) end
    return false
  end
  local n1, name1 = hostPlayerNear(P.p1box.x, P.p1box.y)
  local n2, name2 = hostPlayerNear(P.p2box.x, P.p2box.y)
  if not n1 or not n2 or n1 == n2 then
    if not quiet then hostSay("`4Kedua player harus berdiri di samping display box masing-masing!") end
    return false
  end
  host.mode = mode
  host.busy = true
  host.active = true
  ui.hostBusy = true
  host.prevAP = cfg.anti_pickup
  cfg.anti_pickup = true          -- host tidak mengambil gems / taruhan selama game
  RunThread(function()
    local res = "stop"
    local ok, err = pcall(function()
      if not hostEnsureSupplies(mode == "BTK" and 6 or 2) then
        hostSay("`4Tidak ada Magplant Remote (5640) / Chandelier (340) di inventory!")
        host.auto_block_until = nowMs() + 30000
        res = "none"
        return
      end
      if not host.active then
        res = "none"
        return
      end
      host.collected = false
      host.bet1, host.bet2, host.pot = bet1, bet2, bet1 * 2
      host.t1, host.t2 = {x = P.p1c1.x, y = P.p1c1.y}, {x = P.p2c1.x, y = P.p2c1.y}
      host.p1name, host.p2name = name1, name2
      host.p1netid, host.p2netid = n1, n2
      host.g1, host.g2 = 0, 0
      host.round, host.breaks = 0, 0
      host.choice, host.standing = {}, {}
      host.winner_determined, host.p1_won = false, false
      host.game_count = host.game_count + 1
      local potDl = string.format("%.2f", bet1 * 2 / 100)
      if mode == "BTK" then
        hostSay(string.format("`9Game #%d `2DIMULAI`0! `9%s `0vs `9%s `0- Taruhan `1%s DL`0, tax %d%%. Gems terbanyak menang!",
          host.game_count, name1, name2, potDl, cfg.bj_tax))
      else
        hostSay(string.format("`9Game #%d `2DIMULAI`0! `9%s `0vs `9%s `0- Taruhan `1%s DL`0, tax %d%%. Target %d gems!",
          host.game_count, name1, name2, potDl, cfg.bj_tax, HOST_T))
      end
      Sleep(500)
      -- ambil taruhan dari kedua display box
      hostCollectTile(P.p1box.x, P.p1box.y)
      hostCollectTile(P.p2box.x, P.p2box.y)
      -- tunggu (maks 3 detik) sampai kedua box benar-benar kosong
      local waited = 0
      while waited < 3000 and (hostBet(P.p1box.x, P.p1box.y) > 0 or hostBet(P.p2box.x, P.p2box.y) > 0) do
        Sleep(250)
        waited = waited + 250
      end
      local left1, left2 = hostBet(P.p1box.x, P.p1box.y), hostBet(P.p2box.x, P.p2box.y)
      if left1 > 0 or left2 > 0 then
        -- kembalikan bagian yang sudah terlanjur diambil
        host.bet1, host.bet2 = math.max(0, bet1 - left1), math.max(0, bet2 - left2)
        host.collected = host.bet1 > 0 or host.bet2 > 0
        hostSay("`4Gagal mengambil taruhan dari display box, game dibatalkan")
        host.auto_block_until = nowMs() + 15000   -- Auto Host tidak langsung mencoba lagi
        res = "refund"
        return
      end
      host.collected = true
      host.needClear = false
      if mode == "BTK" then
        res = btkRun()
      else
        res = bjRun()
      end
    end)
    if not ok then
      log("`4[Host] error: " .. tostring(err))
      overlay("`4[Host] error, cek console")
      if host.collected then
        res = "refund"
      end
    end
    if host.collected and (res == "left" or res == "right") then
      host.paying = true
      if not hostPay(res == "left") then
        hostSay("`4Pembayaran gagal / tidak lengkap - cek inventory host dan bayar sisanya manual")
      end
    elseif host.collected then
      pcall(hostRefund)
    end
    hostFinish()
  end)
  return true
end

-- batalkan game: taruhan dikembalikan
local function hostCancel()
  if not host.busy then
    overlay("`4[Host] Tidak ada game yang berjalan")
    return
  end
  if host.paying then
    overlay("`4[Host] Pembayaran sedang berjalan, tidak bisa dibatalkan")
    return
  end
  host.active = false
  host.drop_now = true
  host.manual_check = true
  overlay("`8[Host] Game dibatalkan - taruhan dikembalikan")
end

local function hostManualCheck()
  if not host.active or host.mode ~= "BTK" or host.phase ~= "break" then
    overlay("`4[Host] Tidak ada game BTK yang menunggu chandelier")
    return
  end
  host.manual_check = true
end

local function hostManualDrop()
  if not host.active or not host.winner_determined then
    overlay("`4[Host] Belum ada pemenang")
    return
  end
  if not hostConfirmClick("btk_drop", "Drop ke pemenang") then
    return
  end
  host.drop_now = true
  host.manual_check = true
end

local function hostManualEnd()
  if not host.busy then
    overlay("`4[Host] Tidak ada game yang berjalan")
    return
  end
  if not hostConfirmClick("btk_end", "Akhiri game (taruhan dikembalikan)") then
    return
  end
  hostCancel()
end

-- mulai setup: name = "btk" (terpandu 8 tile) atau nama satu posisi
local function hostSetPendingPos(name)
  if name == "btk" then
    host.setup = {step = 1}
    local msg = "[1/8] Pukul tile: " .. HOST_POS_LABEL[HOST_SETUP_STEPS[1]]
    overlay("`2[Host] " .. msg)
    log("`w[Host] Setup terpandu dimulai. " .. msg)
    return true
  end
  if not HOST_POS_LABEL[name] then
    return false
  end
  host.setup = {name = name}
  local msg = "Pukul tile untuk set posisi " .. HOST_POS_LABEL[name]
  overlay("`2[Host] " .. msg)
  log("`w[Host] " .. msg)
  return true
end

-- dipanggil dari hook OnSendPacketRaw: pukulan untuk set posisi
local function hostSetupPunch(p)
  if not host.setup or type(p) ~= "table" or p.type ~= 3 or p.value ~= PUNCH_ID then
    return false
  end
  local x, y = p.px, p.py
  if type(x) ~= "number" or type(y) ~= "number" then
    return false
  end
  local t = nowMs()
  if t - hostLastPunch < 350 then
    return true
  end
  -- tolak tile yang sudah dipakai posisi lain
  for _, n in ipairs(HOST_POS_NAMES) do
    local q = hostPos(n)
    if q and q.x == x and q.y == y and not (host.setup.name == n) then
      hostLastPunch = t
      overlay("`4[Host] Tile (" .. x .. ", " .. y .. ") sudah dipakai untuk " .. HOST_POS_LABEL[n] .. ", pukul tile lain")
      return true
    end
  end
  if host.setup.name then
    cfg.btk_pos[host.setup.name] = {x = x, y = y}
    local msg = HOST_POS_LABEL[host.setup.name] .. " diset ke (" .. x .. ", " .. y .. ")"
    host.setup = nil
    hostLastPunch = t
    overlay("`2[Host] " .. msg)
    log("`2[Host] " .. msg .. "  (Simpan Config untuk menyimpan posisi)")
    return true
  end
  local step = host.setup.step
  local name = HOST_SETUP_STEPS[step]
  cfg.btk_pos[name] = {x = x, y = y}
  hostLastPunch = t
  if step >= #HOST_SETUP_STEPS then
    host.setup = nil
    local extra = (hostPos("home") and "Home: sudah") or "Home: belum (/btkset home)"
    overlay("`2[Host] Semua 8 tile BTK tersimpan!")
    log("`2[Host] Semua 8 posisi BTK tersimpan. Lanjut: /btkset home (wajib agar host pulang), /btkset tax, /btkset mag. " .. extra)
  else
    host.setup = {step = step + 1}
    local msg = string.format("[%d/8] Sekarang pukul tile: %s", step + 1, HOST_POS_LABEL[HOST_SETUP_STEPS[step + 1]])
    overlay("`2[Host] " .. msg)
    log("`w[Host] " .. msg)
  end
  return true   -- pukulan tidak dikirim
end

-- ================= HOST MANUAL (/take /win1 /win2 /stax) =================
-- Hosting tanpa menjalankan game bot: player drop taruhan di tile masing-masing
-- (posisi dari /pos1 /pos2). Host ketik /take = taruhan kedua player diambil ke
-- inventory & diingat sebagai pot. /take berikutnya menghitung ulang pot dari
-- ambilan terakhir (tidak menumpuk dengan round sebelumnya).
-- Setelah pemenang ditentukan: /win1 atau /win2 = seluruh pot dipotong tax (/stax)
-- lalu di-drop otomatis ke tile pemenang. /winreset = buang pot yang pending.
local manual = {busy = false, bet1 = 0, bet2 = 0, pot = 0, taken = false}
host.manual = manual

local function manualSay(msg)
  say(TAG .. " `0" .. tostring(msg))
end

-- v1.7.6 FIX: pile taruhan jatuh di tile yang dipijak player berdiri (tile di atas
-- display box), tapi beberapa executor melaporkan posisi pile di tile box-nya
-- sendiri. Supaya WL selalu terdeteksi, taruhan dihitung dari display box + tile
-- di atasnya sekaligus.
local function betTiles(box)
  local t = {{x = box.x, y = box.y}}
  if box.y > 0 then
    t[#t + 1] = {x = box.x, y = box.y - 1}   -- tile player (tempat pile jatuh)
  end
  return t
end

-- total taruhan (nilai WL) di satu set tile
local function betAt(tiles)
  local ok, objs = pcall(GetObjectList)
  if not ok or type(objs) ~= "table" then
    return 0
  end
  -- v1.7.7: dedup per oid - beberapa executor melaporkan object yang sama berkali-kali,
  -- tanpa dedup pile yang sama terhitung dobel (taruhan 2 WL terbaca 4 WL dst.)
  local sum, seen = 0, {}
  for _, o in pairs(objs) do
    local id = o and o.pos and itemIdOf(o)
    if id and LOCK_VALUE[id] then
      local oid = tonumber(o.oid)
      if oid == nil or not seen[oid] then
        if oid then
          seen[oid] = true
        end
        local ox, oy = floor(o.pos.x / 32), floor(o.pos.y / 32)
        for _, tl in ipairs(tiles) do
          if ox == tl.x and oy == tl.y then
            -- pile lock selalu berisi minimal 1 lock: count/amount tidak ada = anggap 1
            sum = sum + LOCK_VALUE[id] * (tonumber(o.count) or tonumber(o.amount) or 1)
            break
          end
        end
      end
    end
  end
  return sum
end

-- ambil hanya object lock (taruhan) di set tile - gems lama yang ada di tile tidak
-- ikut terhisap (dipakai /take dan Start Host: gems skor ronde sebelumnya harus tetap ada)
local function collectAt(tiles)
  local ok, objs = pcall(GetObjectList)
  if not ok or type(objs) ~= "table" then
    return
  end
  for _, o in pairs(objs) do
    local id = o and o.pos and itemIdOf(o)
    if id and LOCK_VALUE[id] and o.oid then
      local ox, oy = floor(o.pos.x / 32), floor(o.pos.y / 32)
      for _, tl in ipairs(tiles) do
        if ox == tl.x and oy == tl.y then
          bypassPickup = true
          pcall(SendPacketRaw, false, {type = 11, value = o.oid, x = o.pos.x, y = o.pos.y})
          bypassPickup = false
          Sleep(60)
          break
        end
      end
    end
  end
end

-- /stax <persen>: tax host (dipakai /win1 //win2 dan game bot BTK / BJ)
local function setHostTax(n)
  n = floor(tonumber(n) or -1)
  if n < 0 or n > 50 then
    log("`4Tax tidak valid (0-50). Usage: /stax <persen>  contoh: /stax 5")
    overlay("`4[Host] Usage: /stax <0-50>")
    return false
  end
  cfg.bj_tax = n
  log("`wTax host: `2" .. n .. "%`w  `8(pot 10.000 WL -> tax " .. hostFmtWL(floor(10000 * n / 100 + 0.5)) .. ")")
  overlay("`wTax host: `2" .. n .. "%")
  return true
end

-- /take: ambil taruhan kedua player (display box + tile player) ke inventory host
local function hostManualTake()
  local b1, b2 = hostPos("p1box"), hostPos("p2box")
  if not b1 or not b2 then
    hostNote("Box P1 / P2 belum diset - berdiri di atas display box lalu ketik /pos1 /pos2", "`4")
    return false
  end
  if host.busy or host.active then
    hostNote("Game bot sedang berjalan - /take hanya untuk host manual", "`4")
    return false
  end
  if manual.busy then
    overlay("`e[Host] /take sedang berjalan...")
    return false
  end
  -- v1.7.6 FIX: scan display box + tile player (tempat pile taruhan jatuh)
  local t1, t2 = betTiles(b1), betTiles(b2)
  local bet1, bet2 = betAt(t1), betAt(t2)
  if bet1 <= 0 and bet2 <= 0 then
    hostNote("Tidak ada taruhan di tile P1 / P2 (tile player / display box) - pastikan player sudah drop", "`4")
    return false
  end
  RunThread(function()
    if manual.busy then return end
    manual.busy = true
    local ok, err = pcall(function()
      -- v1.7.6: dekati box dulu supaya paket pickup diterima server
      hostWalkNear(b1.x, b1.y)
      collectAt(t1)
      hostWalkNear(b2.x, b2.y)
      collectAt(t2)
      local waited = 0
      while waited < 3000 and (betAt(t1) > 0 or betAt(t2) > 0) do
        Sleep(250)
        waited = waited + 250
      end
      local left1, left2 = betAt(t1), betAt(t2)
      if left1 > 0 or left2 > 0 then
        hostNote(string.format("Sebagian taruhan gagal diambil (sisa P1 %s, P2 %s) - dekati box lalu /take lagi",
          hostFmtWL(left1), hostFmtWL(left2)), "`4")
      end
      -- yang masuk pot hanya yang benar-benar berhasil diambil (sisa tetap di tile)
      local got1 = math.max(0, bet1 - left1)
      local got2 = math.max(0, bet2 - left2)
      -- v1.7.7 FIX: pot lama yang belum dibayar tidak boleh ikut terbayar round baru
      -- (bug: P1 2 WL + P2 2 WL dibayar 14 WL karena pot /take sebelumnya menumpuk).
      -- pot = ambilan /take SEKARANG saja; pot lama dibuang dan diberitahu.
      if manual.taken and manual.pot > 0 then
        manualSay("`8Pot lama " .. hostFmtWL(manual.pot) .. " belum dibayar & dibuang - pot dihitung ulang dari taruhan round ini")
        log("`8[Host] /winreset = buang pot tanpa /take   /win1 /win2 = bayar pot yang pending")
      end
      manual.bet1, manual.bet2 = got1, got2
      manual.pot = got1 + got2
      manual.taken = manual.pot > 0
      if manual.taken then
        local tax, pay = hostTaxOf(manual.pot)
        manualSay(string.format("`9TAKE: `0P1 `2%s`0 + P2 `2%s `0= pot `1%s`0, tax `4%d%% = %s`0, pemenang dibayar `2%s`0",
          hostFmtWL(got1), hostFmtWL(got2), hostFmtWL(manual.pot), cfg.bj_tax, hostFmtWL(tax), hostFmtWL(pay)))
        log("`8[Host] Pemenang: /win1 = player 1, /win2 = player 2")
      end
    end)
    manual.busy = false
    if not ok then
      log("`4[Host] error take: " .. tostring(err))
    end
  end)
  return true
end

-- /winreset: buang pot yang masih pending (round batal / sudah dibayar manual)
local function hostManualReset()
  if manual.pot <= 0 then
    overlay("`8[Host] Tidak ada pot yang pending")
    return false
  end
  manualSay("`8Pot " .. hostFmtWL(manual.pot) .. " direset `8(round batal / sudah dibayar manual)")
  log("`8[Host] Pot direset: " .. hostFmtWL(manual.pot))
  manual.bet1, manual.bet2, manual.pot, manual.taken = 0, 0, 0, false
  return true
end

-- /win1 / /win2: drop seluruh pot (dipotong tax) ke tile pemenang (tempat berdiri saat /posN)
local function hostManualWin(player)
  player = (tonumber(player) == 2) and 2 or 1
  local box = player == 1 and hostPos("p1box") or hostPos("p2box")
  if not box then
    hostNote("Box P" .. player .. " belum diset - berdiri di atas display box lalu ketik /pos" .. player, "`4")
    return false
  end
  if host.busy or host.active then
    hostNote("Game bot sedang berjalan - /win hanya untuk host manual", "`4")
    return false
  end
  if not manual.taken or manual.pot <= 0 then
    hostNote("Belum ada taruhan yang diambil - ketik /take dulu", "`4")
    return false
  end
  if manual.busy then
    overlay("`e[Host] pembayaran manual sedang berjalan...")
    return false
  end
  local tax, pay = hostTaxOf(manual.pot)
  RunThread(function()
    if manual.busy then return end
    manual.busy = true
    local ok, err = pcall(function()
      local bp = hostBackpackWL()
      if bp ~= nil and bp < pay then
        manualSay("`4Saldo host tidak cukup untuk membayar " .. hostFmtWL(pay) .. "! `4(ada " .. hostFmtWL(bp) .. ")")
        return
      end
      local other = hostPos(player == 1 and "p2box" or "p1box")
      -- v1.7.6: bayaran dijatuhkan tepat di tile pemenang (tile yang dipijak saat /posN)
      local payTile = hostPos(player == 1 and "p1c1" or "p2c1") or box
      hostWalk(payTile.x, payTile.y, 480)
      if other then
        local faceLeft = box.x < other.x
        pcall(SetFacingLeft, faceLeft)
        pcall(SendPacketRaw, false, {type = 0, state = faceLeft and 48 or 32, x = box.x * 32, y = box.y * 32})
        Sleep(260)
      end
      if not hostWaitDrop(pay) then
        manualSay("`4Gagal drop " .. hostFmtWL(pay) .. " ke tile P" .. player .. " - ulangi /win" .. player)
        return
      end
      manualSay(string.format("`2P%d WIN `0- dibayar `2%s `0(pot `1%s `0- tax `4%d%% = %s`0)",
        player, hostFmtWL(pay), hostFmtWL(manual.pot), cfg.bj_tax, hostFmtWL(tax)))
      host.stats.games = host.stats.games + 1
      host.stats.tax_wl = host.stats.tax_wl + tax
      host.stats.volume_wl = host.stats.volume_wl + manual.pot
      manual.taken = false
      manual.bet1, manual.bet2, manual.pot = 0, 0, 0
    end)
    manual.busy = false
    if not ok then
      log("`4[Host] error win: " .. tostring(err))
    end
  end)
  return true
end

-- ================= START HOST (/starthost: 3 ronde chand, maks 21) =================
-- Auto host ala BJ untuk layout /pos1 /pos2 (tile player = p1c1 / p2c1):
--   1. tunggu taruhan P1 & P2 sama besar di tile masing-masing, lalu ambil (mekanisme /take)
--   2. 3 ronde: tiap ronde 1 chandelier ditaruh di tile player (tile yang sama tiap ronde)
--      untuk dipecahkan pemain - total 3 chand per player
--   3. hitung total gems: terbanyak menang, tetapi lewat 21 = kalah (bust).
--      Contoh: P1 18 vs P2 19 -> P2 menang. P1 18 vs P2 21 -> P2 menang.
--   4. pemenang dibayar pot dipotong tax (/stax) otomatis di tile-nya (pola /win).
--      Seri / dua-duanya lewat 21 = taruhan dikembalikan.
-- /stophost = berhenti (taruhan yang sudah diambil dikembalikan). Game berikutnya
-- dimulai otomatis selama /starthost aktif. /cek selama game = gems P1 vs P2.
local SH_ROUNDS, SH_ROUND_TIME, SH_MAKS = 3, 60, 21
local sh = {running = false, gen = 0, pending = nil}
host.sh = sh

-- sesi masih hidup? (gen naik = /stophost atau /starthost baru membatalkan sesi lama)
local function shLive(gen)
  return sh.running and sh.gen == gen
end

-- "left" = P1 menang, "right" = P2 menang, "draw" = seri (sama / dua-duanya lewat 21)
local function shWinner(a, b)
  if a == b or (a > SH_MAKS and b > SH_MAKS) then
    return "draw"
  end
  if a > SH_MAKS then
    return "right"
  end
  if b > SH_MAKS then
    return "left"
  end
  return a > b and "left" or "right"
end

-- /cek: kalau tile P1 / P2 sudah diset, tampilkan gems kedua player + siapa unggul
local function hostCekPos()
  local t1, t2 = hostPos("p1c1"), hostPos("p2c1")
  if not t1 or not t2 then
    return false
  end
  local b1, b2 = hostPos("p1box"), hostPos("p2box")
  local g1 = hostGemsIn(b1 and {t1, b1} or {t1})
  local g2 = hostGemsIn(b2 and {t2, b2} or {t2})
  local w = shWinner(g1, g2)
  local hasil = w == "draw" and "`9SERI" or ("`2" .. (w == "left" and "P1" or "P2") .. " UNGGUL`0")
  local msg = string.format("(gems) `0P1: `2%d `0P2: `2%d `w= %s`0", g1, g2, hasil)
  if g1 > SH_MAKS or g2 > SH_MAKS then
    msg = msg .. " `8(lewat " .. SH_MAKS .. " = kalah)"
  end
  if cfg.gem_auto_chat then
    say(msg)
  end
  overlay(msg)
  log(msg)
  return true
end

-- drop WL di sebuah tile (dipakai bayaran pemenang & pengembalian taruhan)
local function shDropAt(tile, other, amount)
  hostWalk(tile.x, tile.y, 480)
  if other then
    local faceLeft = tile.x < other.x
    pcall(SetFacingLeft, faceLeft)
    pcall(SendPacketRaw, false, {type = 0, state = faceLeft and 48 or 32, x = tile.x * 32, y = tile.y * 32})
    Sleep(260)
  end
  return hostWaitDrop(amount)
end

-- kembalikan taruhan kedua player (seri / batal / stop di tengah game)
local function shRefund(t1, t2, bet1, bet2)
  hostSay("`9Taruhan dikembalikan ke masing-masing player")
  if bet1 > 0 then
    shDropAt(t1, t2, bet1)
  end
  if bet2 > 0 then
    shDropAt(t2, t1, bet2)
  end
  hostRecord("refund", 0)
  manual.bet1, manual.bet2, manual.pot, manual.taken = 0, 0, 0, false
  sh.pending = nil
end

-- satu game lengkap (dipanggil shLoop). gen = nomor sesi (agar /stophost menghentikan game yang berjalan)
local function shGame(gen)
  local P = cfg.btk_pos
  local t1, t2 = P.p1c1, P.p2c1
  local b1, b2 = P.p1box, P.p2box
  local tiles1, tiles2 = betTiles(b1), betTiles(b2)
  host.mode = "SH"
  host.game_count = host.game_count + 1
  host.busy, host.active = true, true
  ui.hostBusy = true
  host.prevAP = cfg.anti_pickup
  cfg.anti_pickup = true          -- gems skor tidak boleh terambil selama game
  host.collected = false
  host.round, host.breaks = 0, 0
  host.winner_determined, host.p1_won = false, false
  host.g1, host.g2 = 0, 0
  host.phase = "waitbet"
  hostSay(string.format("`9Game #%d `2START HOST`0: `9taruhan P1 & P2 sama besar di tile kalian - `0%d ronde chandelier, total gems terbanyak <= `2%d `0menang", host.game_count, SH_ROUNDS, SH_MAKS))
  -- 1) tunggu taruhan kedua player sama besar
  local bet1, bet2, lastNote = 0, 0, -1
  while shLive(gen) do
    bet1, bet2 = betAt(tiles1), betAt(tiles2)
    if bet1 > 0 and bet1 == bet2 then
      local okBet, msgBet = hostBetAllowed(bet1)
      if okBet then
        break
      end
      if bet1 ~= lastNote then
        lastNote = bet1
        hostSay(msgBet)
      end
    elseif (bet1 > 0 or bet2 > 0) and math.max(bet1, bet2) ~= lastNote then
      lastNote = math.max(bet1, bet2)
      hostSay(string.format("`9Taruhan belum seimbang: `0P1 `2%s `0| P2 `2%s`0", hostFmtWL(bet1), hostFmtWL(bet2)))
    end
    Sleep(600)
  end
  if not shLive(gen) then
    hostFinish()
    return
  end
  -- 2) ambil taruhan kedua player (mekanisme /take)
  host.phase = "take"
  hostSay("`9Taruhan cocok `2" .. hostFmtWL(bet1 * 2) .. "`9 - mengambil...")
  local taken = false
  for _ = 1, 3 do
    hostWalkNear(b1.x, b1.y)
    collectAt(tiles1)
    hostWalkNear(b2.x, b2.y)
    collectAt(tiles2)
    local waited = 0
    while waited < 2500 and shLive(gen) and (betAt(tiles1) > 0 or betAt(tiles2) > 0) do
      Sleep(250)
      waited = waited + 250
    end
    if betAt(tiles1) == 0 and betAt(tiles2) == 0 then
      taken = true
      break
    end
    if not shLive(gen) then
      break
    end
  end
  if not shLive(gen) or not taken then
    local left1, left2 = betAt(tiles1), betAt(tiles2)
    if not taken then
      hostSay("`4Gagal mengambil taruhan - game dibatalkan, taruhan dikembalikan")
    end
    shRefund(t1, t2, math.max(0, bet1 - left1), math.max(0, bet2 - left2))
    hostFinish()
    return
  end
  host.bet1, host.bet2, host.pot = bet1, bet2, bet1 * 2
  host.collected = true
  sh.pending = {t1 = t1, t2 = t2, bet1 = bet1, bet2 = bet2}
  manual.bet1, manual.bet2, manual.pot, manual.taken = bet1, bet2, bet1 * 2, true
  local n1, name1 = hostPlayerNear(b1.x, b1.y)
  local n2, name2 = hostPlayerNear(b2.x, b2.y)
  host.p1name, host.p2name = name1 or "P1", name2 or "P2"
  host.p1netid, host.p2netid = n1, n2
  hostSay(string.format("`9Game #%d `2DIMULAI`0! `9%s `0vs `9%s `0- pot `1%s`0, tax `4%d%%`0. `9Pecahkan chandelier kalian tiap ronde!", host.game_count, host.p1name, host.p2name, hostFmtWL(bet1 * 2), cfg.bj_tax))
  if not hostEnsureSupplies(SH_ROUNDS * 2) then
    hostSay("`4Tidak ada Magplant Remote (5640) / Chandelier (340) di inventory!")
    shRefund(t1, t2, bet1, bet2)
    hostFinish()
    return
  end
  -- gems yang sudah ada di tile tidak ikut dihitung (baseline)
  local base1 = hostGemsIn({t1, b1})
  local base2 = hostGemsIn({t2, b2})
  -- 3) tiga ronde: tiap ronde 1 chand per player di tile yang sama
  local prev1, prev2 = 0, 0
  local function abort()
    shRefund(t1, t2, bet1, bet2)
    hostFinish()
  end
  for round = 1, SH_ROUNDS do
    if not shLive(gen) then
      abort()
      return
    end
    host.round = round
    host.phase = "place"
    local function placeOne(t)
      hostPlaceChandelier(t.x, t.y)
      local waited = 0
      while waited < 5000 and shLive(gen) and hostTileEmpty(t.x, t.y) do
        Sleep(250)
        waited = waited + 250
      end
      return not hostTileEmpty(t.x, t.y)
    end
    if not placeOne(t1) or not placeOne(t2) then
      hostSay("`4Gagal menaruh chandelier (Remote 5640 / Chandelier 340 habis, atau player berdiri di tile?) - game dibatalkan")
      abort()
      return
    end
    if not shLive(gen) then
      abort()
      return
    end
    host.phase = "break"
    hostSay(string.format("`9Ronde `2%d/%d`9 - pecahkan chandelier kalian! `8(%ds)", round, SH_ROUNDS, SH_ROUND_TIME))
    if not btkWaitBroken({t1, t2}, SH_ROUND_TIME) then
      hostSay("`9Waktu ronde habis - lanjut dengan gems yang ada")
    end
    if not shLive(gen) then
      abort()
      return
    end
    Sleep(1200)     -- beri waktu gems terakhir jatuh
    local cur1 = math.max(0, hostGemsIn({t1, b1}) - base1)
    local cur2 = math.max(0, hostGemsIn({t2, b2}) - base2)
    hostSay(string.format("`9Ronde %d: `0%s `2+%d `0(total `2%d`0) `9| `0%s `2+%d `0(total `2%d`0)",
      round, host.p1name, cur1 - prev1, cur1, host.p2name, cur2 - prev2, cur2))
    prev1, prev2 = cur1, cur2
  end
  -- 4) hitung total & tentukan pemenang
  host.phase = "check"
  Sleep(1500)
  local g1 = math.max(0, hostGemsIn({t1, b1}) - base1)
  local g2 = math.max(0, hostGemsIn({t2, b2}) - base2)
  host.g1, host.g2 = g1, g2
  local res = shWinner(g1, g2)
  if res == "draw" then
    hostSay(string.format("`0%s `2%d `0- `2%d `0%s `9SERI `8(sama / dua-duanya lewat %d)`9 - taruhan dikembalikan",
      host.p1name, g1, g2, host.p2name, SH_MAKS))
    shRefund(t1, t2, bet1, bet2)
  else
    host.winner_determined = true
    host.p1_won = res == "left"
    local winName = res == "left" and host.p1name or host.p2name
    local winNum = res == "left" and 1 or 2
    local bustNote = ((res == "left" and g2 > SH_MAKS) or (res == "right" and g1 > SH_MAKS))
      and (" `8(lawan lewat " .. SH_MAKS .. ")") or ""
    hostSay(string.format("`0%s `2%d `0- `2%d `0%s `2%s MENANG!`0%s", host.p1name, g1, g2, host.p2name, winName, bustNote))
    host.phase = "drop"
    local tax, pay = hostTaxOf(host.pot)
    if pay <= 0 then
      hostSay("`9Taruhan habis oleh tax")
      hostRecord(winNum == 1 and "P1" or "P2", tax)
    else
      local bp = hostBackpackWL()
      if bp ~= nil and bp < pay then
        hostSay("`4Saldo host tidak cukup untuk membayar " .. hostFmtWL(pay) .. " `4(ada " .. hostFmtWL(bp) .. ") - bayar manual: /win" .. winNum)
        -- state manual dibiarkan supaya /win<1/2> bisa dipakai setelah saldo cukup
      else
        local payTile, otherTile = res == "left" and t1 or t2, res == "left" and t2 or t1
        if shDropAt(payTile, otherTile, pay) then
          hostSay(string.format("`2%s `0dibayar `2%s `0(pot `1%s `0- tax `4%d%% = %s`0)", winName, hostFmtWL(pay), hostFmtWL(host.pot), cfg.bj_tax, hostFmtWL(tax)))
          hostRecord(winNum == 1 and "P1" or "P2", tax)
          manual.bet1, manual.bet2, manual.pot, manual.taken = 0, 0, 0, false
        else
          hostSay("`4Gagal drop " .. hostFmtWL(pay) .. " - ulangi /win" .. winNum)
          -- state manual dibiarkan untuk /win<1/2>
        end
      end
    end
  end
  sh.pending = nil
  hostFinish()
end

-- thread Start Host: jalan terus; satu game per iterasi selama aktif
local function shLoop()
  while true do
    if sh.running then
      local gen = sh.gen
      local ok, err = pcall(shGame, gen)
      if not ok then
        log("`4[starthost] error: " .. tostring(err))
        if sh.pending then      -- taruhan sudah diambil tapi game error: kembalikan
          pcall(shRefund, sh.pending.t1, sh.pending.t2, sh.pending.bet1, sh.pending.bet2)
          sh.pending = nil
        end
        hostFinish()
        overlay("`4[Host] Start Host error - cek console")
      end
      Sleep(2000)
    else
      Sleep(400)
    end
  end
end

-- /starthost: mulai auto host 3 ronde (butuh posisi /pos1 /pos2 atau /btkset)
local function hostStarthost()
  if sh.running then
    overlay("`e[Host] Start Host sudah berjalan - /stophost untuk berhenti")
    return false
  end
  if host.busy or host.active then
    hostNote("Game lain sedang berjalan - tunggu selesai atau batalkan dulu", "`4")
    return false
  end
  local need = {"p1box", "p1c1", "p2box", "p2c1"}
  for _, n in ipairs(need) do
    if not hostPos(n) then
      hostNote("Posisi belum lengkap - berdiri di atas display box player lalu ketik /pos1 /pos2", "`4")
      return false
    end
  end
  sh.gen = sh.gen + 1
  sh.running = true
  startThread("starthost", shLoop)
  local msg = "`2START HOST AKTIF`w: tunggu taruhan -> ambil -> 3 ronde chand -> cek gems (maks 21) -> bayar pemenang"
  log("`w" .. msg)
  overlay(msg)
  return true
end

-- /stophost: berhenti; taruhan game yang sedang berjalan dikembalikan
local function hostStophost()
  if not sh.running then
    overlay("`8[Host] Start Host tidak sedang berjalan")
    return false
  end
  sh.running = false
  sh.gen = sh.gen + 1          -- game yang sedang jalan berhenti & mengembalikan taruhan
  log("`wStart Host: `4STOP")
  overlay("`wStart Host: `4STOP `8(taruhan yang sudah diambil dikembalikan)")
  return true
end

-- ================= AUTO HOST & HOST ADS =================
-- Auto Host: tiap 600 ms cek taruhan di kedua box. Kalau cocok dan kedua player
-- berdiri di samping box-nya, game (BTK / BJ sesuai host_mode) dimulai otomatis.
hostAutoLoop = function()
  while cfg.host_auto do
    local ok, err = pcall(function()
      if not host.busy and not host.active and not host.setup and not dropBusy
        and nowMs() >= (host.auto_block_until or 0) then
        local mode = string.upper(tostring(cfg.host_mode or "BTK"))
        if hostSetupComplete(mode == "BTK") then
          local P = cfg.btk_pos
          local b1, b2 = hostBet(P.p1box.x, P.p1box.y), hostBet(P.p2box.x, P.p2box.y)
          if host.needClear then
            if b1 == 0 and b2 == 0 then host.needClear = false end
          elseif b1 > 0 and b1 == b2 then
            if not hostStart(mode, true) then
              host.auto_block_until = nowMs() + 4000   -- jangan spam cek kalau syarat belum terpenuhi
            end
          end
        end
      end
    end)
    if not ok then
      log("`4[hostauto] " .. tostring(err))
    end
    Sleep(600)
  end
end

-- iklan host: kirim pesan tiap host_ad_interval detik, jeda saat game berjalan
hostAdLoop = function()
  local nextAt = nowMs() + 3000
  while cfg.host_ad_enabled do
    Sleep(1000)
    if not cfg.host_ad_enabled then
      return
    end
    if host.busy or host.active or currentWorld() == "-" then
      nextAt = math.max(nextAt, nowMs() + 10000)
    elseif nowMs() >= nextAt then
      local txt = tostring(cfg.host_ad_text or ""):gsub("[\r\n|]", " "):gsub("{min}", tostring(tonumber(cfg.btk_min_bet_dl) or 0))
      if txt ~= "" then
        say(txt)
      end
      nextAt = nowMs() + math.max(20, floor(tonumber(cfg.host_ad_interval) or 60)) * 1000
    end
  end
end

local function setHostAuto(on)
  cfg.host_auto = on and true or false
  refreshThreads()
  log("`wAuto Host: " .. stateText(cfg.host_auto) .. " `w(mode " .. string.upper(tostring(cfg.host_mode or "BTK")) .. ")")
  overlay("`wAuto Host: " .. stateText(cfg.host_auto))
end

local function setHostMode(mode)
  mode = string.upper(tostring(mode or ""))
  if mode ~= "BTK" and mode ~= "BJ" then
    return false
  end
  cfg.host_mode = mode
  log("`wAuto Host mode: " .. mode)
  overlay("`wAuto Host mode: " .. mode)
  return true
end

local function setHostAds(on)
  cfg.host_ad_enabled = on and true or false
  refreshThreads()
  local msg = cfg.host_ad_enabled and "`2Host Ads ON" or "`4Host Ads OFF"
  log("`w" .. msg)
  overlay(msg)
end

-- nama yang dipakai bagian lain script (UI, command, hook, config)
return {
  st = host, autoLoop = hostAutoLoop, adLoop = hostAdLoop,
  hostStart = hostStart, hostCancel = hostCancel, hostManualCheck = hostManualCheck, hostManualDrop = hostManualDrop, hostManualEnd = hostManualEnd,
  hostSetPendingPos = hostSetPendingPos, hostSetupPunch = hostSetupPunch, hostOnTalk = hostOnTalk,
  hostPos = hostPos, hostBet = hostBet, hostTaxOf = hostTaxOf, hostFmtWL = hostFmtWL, hostBackpackWL = hostBackpackWL,
  hostStatusText = hostStatusText, hostConfirmArmed = hostConfirmArmed, hostTakeRemote = hostTakeRemote,
  hostEncodePos = hostEncodePos, hostDecodePos = hostDecodePos, hostDecodeLegacyPos = hostDecodeLegacyPos,
  hostSavePlayerPos = hostSavePlayerPos, hostSavePosFromSelf = hostSavePosFromSelf,
  hostManualTake = hostManualTake, hostManualWin = hostManualWin, setHostTax = setHostTax,
  hostManualReset = hostManualReset,
  hostStarthost = hostStarthost, hostStophost = hostStophost, hostCekPos = hostCekPos,
  setHostAuto = setHostAuto, setHostMode = setHostMode, setHostAds = setHostAds,
  HOST_POS_NAMES = HOST_POS_NAMES, HOST_POS_LABEL = HOST_POS_LABEL, HOST_SETUP_STEPS = HOST_SETUP_STEPS,
  MAGPLANT_REMOTE = MAGPLANT_REMOTE, CHANDELIER = CHANDELIER
}
end)()
local runCommand          -- diisi setelah blok fitur (v1.7)
local menuDialog          -- v1.7.3: menu dialog game (/menu), diisi di bagian MENU DIALOG

local F = (function()
-- ================= FITUR TAMBAHAN (v1.7) =================
-- Bagian ini memakai util & state (X) yang dideklarasikan di bagian STATE.

-- nama tombol virtual-key untuk tampilan hotkey
local HK_NAMES = {
  [8] = "Backspace", [9] = "Tab", [12] = "Numpad 5", [13] = "Enter", [16] = "Shift", [17] = "Ctrl",
  [18] = "Alt", [19] = "Pause", [20] = "Caps Lock", [27] = "Esc", [32] = "Space", [33] = "Page Up",
  [34] = "Page Down", [35] = "End", [36] = "Home", [37] = "Left", [38] = "Up", [39] = "Right",
  [40] = "Down", [45] = "Insert", [46] = "Delete", [96] = "Numpad 0", [97] = "Numpad 1", [98] = "Numpad 2",
  [99] = "Numpad 3", [100] = "Numpad 4", [101] = "Numpad 5", [102] = "Numpad 6", [103] = "Numpad 7",
  [104] = "Numpad 8", [105] = "Numpad 9", [106] = "Numpad *", [107] = "Numpad +", [109] = "Numpad -",
  [110] = "Numpad .", [111] = "Numpad /", [144] = "Num Lock", [145] = "Scroll Lock", [186] = ";",
  [187] = "=", [188] = ",", [189] = "-", [190] = ".", [191] = "/", [192] = "`", [219] = "[",
  [220] = "\\", [221] = "]", [222] = "'"
}
for i = 112, 123 do
  HK_NAMES[i] = "F" .. (i - 111)
end

local function keyName(vk)
  vk = tonumber(vk) or 0
  if HK_NAMES[vk] then
    return HK_NAMES[vk]
  end
  if (vk >= 48 and vk <= 57) or (vk >= 65 and vk <= 90) then
    return string.char(vk)
  end
  return "VK#" .. vk
end

-- efek partikel "klik" di tile (dipakai click-to-teleport)
local function sendTileEffect(x, y)
  local pkt = {type = 17, netid = 88, snetid = -1, state = 0, value = 0, x = x, y = y,
    xspeed = 8, yspeed = 88, dropped = 0, padding1 = 0, padding2 = 88, padding4 = 0, padding5 = 0, px = 0, py = 0}
  pcall(SendPacketRaw, true, pkt)   -- hanya layar sendiri, jangan dikirim ke server
end

-- angka melayang di atas tile (dipakai gem detector)
local function sendFloatingNumber(amount, x, y)
  amount = floor(tonumber(amount) or 0)
  if amount == 0 then
    return
  end
  X.sendVariant({[0] = "OnParticleEffect", [1] = 181, [2] = {x = x, y = y}, [3] = amount * 1.0, [4] = 0.0}, -1)
end

-- ================= NAME TAG (rank title / spin title / ping tag) =================
-- Hanya tampilan di layar sendiri (OnNameChanged ke client lokal).
local function playerMod(netid, p)
  if X.mod[netid] == nil and p then
    X.mod[netid] = (X.isOnField(p.mstate) or X.isOnField(p.smstate)) and true or false
  end
  return X.mod[netid] == true
end

-- peran player di world: "owner" / "admin" / lainnya ("" kalau executor tidak punya GetWorldLockRole)
local function worldRole(userid)
  if type(GetWorldLock) ~= "function" or type(GetWorldLockRole) ~= "function" or (tonumber(userid) or 0) <= 0 then
    return ""
  end
  local ok, wl = pcall(GetWorldLock)
  if not ok or wl == nil then
    return ""
  end
  local ok2, role = pcall(GetWorldLockRole, wl, userid)
  return ok2 and tostring(role or "") or ""
end

local function decoratedName(netid)
  netid = tonumber(netid)
  if not netid then
    return nil
  end
  local p
  local ok, list = pcall(GetPlayerList)
  if ok and type(list) == "table" then
    for _, q in pairs(list) do
      if tonumber(q.netid) == netid then
        p = q
        break
      end
    end
  end
  local me = localPlayer()
  local isLocal = (me ~= nil and tonumber(me.netid) == netid)
  local base = X.base[netid]
  if not base then
    if isLocal and me and me.name then
      base = tostring(me.name)
    elseif p and p.name then
      base = tostring(p.name)
    end
    if base then
      X.base[netid] = base
    end
  end
  if not base then
    return nil
  end
  playerMod(netid, p)
  local userid = (p and tonumber(p.userid)) or (isLocal and me and tonumber(me.userid)) or 0
  local out = ""
  if cfg.ping_tag and isLocal then
    local okp, ping = pcall(GetPing)
    ping = okp and floor(tonumber(ping) or 0) or 0
    local col = ping <= 90 and "`2" or (ping <= 180 and "`9" or "`4")
    out = "`0[`o" .. col .. ping .. "`0] "
  end
  if cfg.rank_titles and userid > 0 then
    if X.mod[netid] then
      out = out .. "`0[`#@Mods`0] "
    else
      local role = worldRole(userid)
      if role == "owner" then
        out = out .. "`0[`6Owner World`0] "
      elseif role == "admin" then
        out = out .. "`0[`2Admin`0] "
      else
        out = out .. "`0[`7Player`0] "
      end
    end
  end
  out = out .. base
  if cfg.spin_titles and X.spin[netid] then
    local n = X.spin[netid]
    local col = n == 0 and "`2" or (n % 2 == 1 and "`4" or "`b")
    out = out .. " `7[" .. col .. n .. "`7]"
  end
  return out, X.wid[netid] or 0
end

local function applyName(netid)
  local name, wid = decoratedName(netid)
  if name then
    X.sendVariant({[0] = "OnNameChanged", [1] = name, [2] = string.format('{"PlayerWorldID":%d}', wid or 0)}, netid)
  end
end

local function refreshNames()
  local ok, list = pcall(GetPlayerList)
  if not ok or type(list) ~= "table" then
    return
  end
  for _, p in pairs(list) do
    local netid = tonumber(p.netid)
    if netid and p.name then
      if not X.base[netid] then
        X.base[netid] = tostring(p.name)
      end
      playerMod(netid, p)
      applyName(netid)
    end
  end
end

local function recordSpin(netid, n)
  netid = tonumber(netid)
  if not netid or not n then
    return
  end
  X.spin[netid] = n
  if cfg.spin_titles then
    RunThread(function()
      Sleep(60)
      applyName(netid)
    end)
  end
end

-- ================= ANTI SLAVE =================
local function removeSlave(netid, spawnStr)
  X.hidden[netid] = X.hidden[netid] or spawnStr
  X.sendVariant({[0] = "OnRemove", [1] = "netID|" .. netid, [2] = "pId|1"}, -1)
end

local function removeAllSlaves()
  local n = 0
  local ok, list = pcall(GetPlayerList)
  if not ok or type(list) ~= "table" then
    return 0
  end
  for _, p in pairs(list) do
    local netid = tonumber(p.netid)
    if netid and p.name and X.isSlaveName(p.name) then
      if not X.hidden[netid] then
        X.hidden[netid] = string.format(
          "spawn|avatar\nnetID|%d\nuserID|%d\ncolrect|0|0|20|30\nposXY|%d|%d\nname|%s\ncountry|%s\ninvis|%d\nmstate|%d\nsmstate|%d",
          netid, floor(tonumber(p.userid) or 1),
          floor(tonumber(p.pos and p.pos.x) or 0), floor(tonumber(p.pos and p.pos.y) or 0),
          tostring(p.name), tostring(p.country or "us"),
          (p.invisible and 1 or 0), (X.isOnField(p.mstate) and 1 or 0), (X.isOnField(p.smstate) and 1 or 0))
      end
      removeSlave(netid, X.hidden[netid])
      n = n + 1
    end
  end
  return n
end

local function restoreAllSlaves()
  local n = 0
  local function cloth()
    return {x = 0.0, y = 0.0, z = 0.0, 0, 0, 0}
  end
  if X.world and X.world ~= currentWorld() then
    X.hidden = {}
  end
  for netid in pairs(X.hidden) do
    X.sendVariant({[0] = "OnSpawn", [1] = X.hidden[netid]}, -1)
    X.sendVariant({[0] = "OnSetClothing", [1] = cloth(), [2] = cloth(), [3] = cloth(), [4] = 2190853119, [5] = cloth()}, netid)
    X.sendVariant({[0] = "OnInvis", [1] = 0}, netid)
    n = n + 1
  end
  X.hidden = {}
  return n
end

local function setAntiSlave(on)
  cfg.anti_slave = on and true or false
  local n
  if cfg.anti_slave then
    n = removeAllSlaves()
  else
    n = restoreAllSlaves()
  end
  log("`wAnti Slave: " .. stateText(cfg.anti_slave) .. " `w(" .. n .. " player)")
  overlay("`wAnti Slave: " .. stateText(cfg.anti_slave))
end

-- ================= ANTI LAG =================
local function setAntiLag(on)
  cfg.anti_lag = on and true or false
  pcall(ChangeValue, "[C] No render shadow", cfg.anti_lag)
  pcall(ChangeValue, "[C] No render particle", cfg.anti_lag)
  pcall(ChangeValue, "[C] No render object", cfg.anti_lag)
  pcall(ChangeValue, "[C] No render name", false)
  log("`wAnti Lag: " .. stateText(cfg.anti_lag) .. " `w(nama player tetap tampil)")
  overlay("`wAnti Lag: " .. stateText(cfg.anti_lag))
end

-- ================= GEM DETECTOR =================
local function gemsAtTile(tx, ty)
  local ok, objs = pcall(GetObjectList)
  if not ok or type(objs) ~= "table" then
    return 0
  end
  local sum = 0
  for _, o in pairs(objs) do
    if o and o.pos and itemIdOf(o) == ITEM.GEMS and floor(o.pos.x / 32) == tx and floor(o.pos.y / 32) == ty then
      sum = sum + (tonumber(o.amount) or tonumber(o.count) or 0)
    end
  end
  return floor(sum)
end

local function gemShow(tx, ty)
  local key, t = tx .. "_" .. ty, nowMs()
  if t - (X.gemTouch[key] or 0) < 250 then
    return
  end
  local n = gemsAtTile(tx, ty)
  if n > 0 then
    X.gemTouch[key] = t
    sendFloatingNumber(n, tx * 32 + 16, ty * 32 + 16)
  end
end

-- dipanggil dari hook world touch (x, y = pixel)
local function gemTouch(x, y)
  if not cfg.gemdetect or not x or not y then
    return
  end
  gemShow(floor(x / 32), floor(y / 32))
end

-- dipanggil dari hook raw packet saat gems jatuh (x, y = pixel)
local function gemPacket(x, y)
  if not cfg.gemdetect or not x or not y then
    return
  end
  local tx, ty = floor(x / 32), floor(y / 32)
  RunThread(function()
    Sleep(200)
    gemShow(tx, ty)
  end)
end

-- ================= AUTO CEK GEMS (v1.7.2) =================
-- Auto deteksi gems yang keluar dari hasil break chandelier: tunggu gems berhenti
-- bertambah, lalu keluarkan angkanya (melayang di tiap tile berisi gems) dan umumkan
-- "(gems) Kiri:x Kanan:y = ..."
-- Tengah = posisi kamu saat gems dideteksi, kiri/kanan = sisi dari posisi itu.

-- foto gems lama: gems yang sudah ada di lantai tidak ikut dihitung sebagai hasil break
local function gemPhoto()
  local photo = {}
  local ok, objs = pcall(GetObjectList)
  if ok and type(objs) == "table" then
    for _, o in pairs(objs) do
      if o and o.oid and itemIdOf(o) == ITEM.GEMS then
        photo[o.oid] = tonumber(o.amount) or tonumber(o.count) or 0
      end
    end
  end
  return photo
end

-- hitung gems baru di sekitar posisi player (kolom tile kamu sendiri tidak dihitung).
-- baseline = gems lama yang tidak ikut dihitung (nil = hitung semua yang terlihat).
-- row = jika diisi, hanya baris tile itu yang dihitung (hitung per baris).
-- hasil: kiri, kanan, daftar tile {x=, y=, n=} yang berisi gems baru
local function gemScan(baseline, row)
  local tiles = {}
  local me = localPlayer()
  if not me or not me.pos then
    return 0, 0, tiles
  end
  local ok, objs = pcall(GetObjectList)
  if not ok or type(objs) ~= "table" then
    return 0, 0, tiles
  end
  baseline = baseline or {}
  local cx, cy = floor(me.pos.x / 32), floor(me.pos.y / 32)
  local w = tonumber(cfg.gem_area_w) or 8
  local h = tonumber(cfg.gem_area_h) or 5
  local kiri, kanan, perTile = 0, 0, {}
  for _, o in pairs(objs) do
    if o and o.pos and itemIdOf(o) == ITEM.GEMS then
      local ox, oy = floor(o.pos.x / 32), floor(o.pos.y / 32)
      local dx = ox - cx
      if dx ~= 0 and abs(dx) <= w and abs(oy - cy) <= h and (not row or oy == row) then
        local n = (tonumber(o.amount) or tonumber(o.count) or 0) - (o.oid and baseline[o.oid] or 0)
        if n > 0 then
          if dx < 0 then kiri = kiri + n else kanan = kanan + n end
          local key = tostring(ox) .. "_" .. tostring(oy)
          perTile[key] = (perTile[key] or 0) + n
        end
      end
    end
  end
  for key, n in pairs(perTile) do
    local x, y = key:match("^(%-?%d+)_(%-?%d+)$")
    tiles[#tiles + 1] = {x = tonumber(x) or 0, y = tonumber(y) or 0, n = n}
  end
  return floor(kiri), floor(kanan), tiles
end

-- penentu hasil: MODE tinggi = gems terbanyak menang,
-- MAKS = batas kalah (kalau dua-duanya lewat MAKS: yang terkecil menang)
local function gemWinner(a, b)
  if a == b then
    return "seri"
  end
  local maks = tonumber(cfg.gem_auto_maks) or 21
  if a > maks and b > maks then
    return a < b and "kiri" or "kanan"
  end
  if a > maks then
    return "kanan"
  end
  if b > maks then
    return "kiri"
  end
  if (a > b) == (cfg.gem_auto_mode ~= "rendah") then
    return "kiri"
  end
  return "kanan"
end

local function gemAutoAnnounce(kiri, kanan, tiles)
  -- angka gems yang keluar dari break, melayang di tiap tile
  for _, t in ipairs(tiles) do
    sendFloatingNumber(t.n, t.x * 32 + 16, t.y * 32 + 16)
  end
  local w = gemWinner(kiri, kanan)
  local hasil = "`2" .. w:upper() .. " WIN"
  if w == "seri" then
    hasil = "`9SERI"
  end
  local msg = "(gems) " .. (w == "kiri" and "`2" or "`w") .. "Kiri:" .. kiri .. " " ..
    (w == "kanan" and "`2" or "`w") .. "Kanan:" .. kanan .. " `w= " .. hasil
  if cfg.gem_auto_chat then
    say(msg)
  end
  overlay(msg)
  log(msg)
end

-- thread: tunggu gems baru muncul dari break, tunggu berhenti bertambah, lalu umumkan
local function gemAutoLoop()
  -- gems yang sudah ada saat fitur dinyalakan tidak ikut dihitung
  local baseline = gemPhoto()
  while cfg.gem_auto do
    local kiri, kanan, tiles = gemScan(baseline)
    if kiri + kanan > 0 then
      -- tunggu gems berhenti bertambah (biar tidak kepotong)
      local a, b = -1, -1
      repeat
        Sleep(700)
        kiri, kanan, tiles = gemScan(baseline)
        if kiri == a and kanan == b then
          break
        end
        a, b = kiri, kanan
      until false
      gemAutoAnnounce(kiri, kanan, tiles)
      -- gems ini sudah diumumkan: jangan dihitung lagi saat break berikutnya
      baseline = gemPhoto()
    end
    Sleep(150)
  end
end

-- v1.7.3 (/cek): cek gems sekarang - hitung semua gems yang terlihat di area
-- (baris = jika diisi, hanya baris tile itu yang dihitung)
local function gemCheckNow(row)
  local kiri, kanan, tiles = gemScan(nil, row)
  if kiri + kanan == 0 then
    local msg = "(gems) Kiri:0 Kanan:0"
    if cfg.gem_auto_chat then
      say(msg)
    end
    overlay(msg)
    log(msg)
    return
  end
  gemAutoAnnounce(kiri, kanan, tiles)
end

-- v1.7.13: Punch Cek Gems (/pcek) - pukul tile = hitung semua gems yang drop di tile
-- itu, tunggu jumlahnya berhenti bertambah, lalu umumkan di chat server supaya
-- SEMUA player lihat "(gems) N gems di tile (x, y)". Tile kosong (0 gems) hanya
-- tampil overlay di layar sendiri biar tidak spam chat saat farming.
local gemcekTouch, gemcekLastSay = {}, 0
local function punchGemCek(tx, ty)
  local key, t = tx .. "_" .. ty, nowMs()
  if t - (gemcekTouch[key] or 0) < 1500 then
    return
  end
  gemcekTouch[key] = t
  RunThread(function()
    -- tunggu gems keluar & berhenti bertambah
    local n, a, tries = -1, -1, 0
    repeat
      Sleep(500)
      n = gemsAtTile(tx, ty)
      if n == a then break end
      a = n
      tries = tries + 1
    until tries >= 5
    if n <= 0 then
      overlay("`wTile (" .. tx .. ", " .. ty .. "): `40 gems")
      return
    end
    -- jaga jarak antar pesan chat biar tidak kena rate limit
    local wait = 900 - (nowMs() - gemcekLastSay)
    if wait > 0 then Sleep(wait) end
    gemcekLastSay = nowMs()
    local msg = "(gems) `2" .. n .. " `wgems di tile (" .. tx .. ", " .. ty .. ")"
    say(msg)
    overlay(msg)
    log(msg)
    sendFloatingNumber(n, tx * 32 + 16, ty * 32 + 16)
  end)
end

-- v1.7.3 (/gems): ambil semua gems di sekitar player
local function gemTakeAll()
  RunThread(function()
    local me = localPlayer()
    if not me or not me.pos then
      return
    end
    local ok, objs = pcall(GetObjectList)
    if not ok or type(objs) ~= "table" then
      return
    end
    local range = tonumber(cfg.collect_range) or 4
    local cx, cy = floor(me.pos.x / 32), floor(me.pos.y / 32)
    local n = 0
    for _, o in pairs(objs) do
      if o and o.pos and o.oid and itemIdOf(o) == ITEM.GEMS then
        local ox, oy = floor(o.pos.x / 32), floor(o.pos.y / 32)
        if abs(ox - cx) <= range and abs(oy - cy) <= range then
          bypassPickup = true
          pcall(SendPacketRaw, false, {type = 11, value = o.oid, x = o.pos.x, y = o.pos.y})
          bypassPickup = false
          n = n + 1
          if n % 6 == 0 then
            Sleep(20)
          end
        end
      end
    end
    if n == 0 then
      log("`9Tidak ada gems di sekitar (radius " .. range .. " tile).")
    else
      log("`2" .. n .. " tumpukan gems diambil.")
      overlay("`2[Gems] " .. n .. " tumpukan diambil")
    end
  end)
end

-- v1.7.3 (/convert + pukul telepon + wrench tile kosong):
-- gabungkan tiap 100 DL jadi 1 BGL, berhenti sendiri kalau DL kurang dari 100
local convBusy = false
local function convertDLtoBGL()
  if type(GetItemCount) ~= "function" then
    log("`4Convert DL butuh GetItemCount, tidak tersedia di executor")
    return
  end
  if convBusy then
    overlay("`e[Convert] sedang berjalan...")
    return
  end
  RunThread(function()
    convBusy = true
    local ok, err = pcall(function()
      local beforeBGL = itemCount(ITEM.BLUE_GEM_LOCK) or 0
      local dl = itemCount(ITEM.DIAMOND_LOCK) or 0
      if dl < 100 then
        log("`9DL kurang dari 100 (sekarang " .. dl .. "), tidak ada yang dikonversi.")
        return
      end
      local gagalBerturut = 0
      while (itemCount(ITEM.DIAMOND_LOCK) or 0) >= 100 do
        local sebelumDL = itemCount(ITEM.DIAMOND_LOCK) or 0
        wear(ITEM.DIAMOND_LOCK)
        -- tunggu sampai 100 DL tergabung jadi 1 BGL
        local waited = 0
        while waited < 2000 and (itemCount(ITEM.DIAMOND_LOCK) or 0) >= sebelumDL do
          Sleep(50)
          waited = waited + 50
        end
        if (itemCount(ITEM.DIAMOND_LOCK) or 0) < sebelumDL then
          gagalBerturut = 0
        else
          gagalBerturut = gagalBerturut + 1
          if gagalBerturut >= 2 then
            log("`4Konversi berhenti, server tidak merespons.")
            break
          end
        end
      end
      local jadiBGL = (itemCount(ITEM.BLUE_GEM_LOCK) or 0) - beforeBGL
      if jadiBGL > 0 then
        log("`2Konversi selesai: " .. jadiBGL .. " BGL baru (dari " .. (jadiBGL * 100) .. " DL).")
        overlay("`2[Convert] " .. jadiBGL .. " BGL baru")
      end
    end)
    convBusy = false
    if not ok then
      log("`4[Convert] " .. tostring(err))
    end
  end)
end

-- ================= PUNCH EFFECT =================
local PUNCH_PRESETS = {
  {0, "Normal Hand"}, {1, "Cyclopean Visor"}, {2, "Heartbow"}, {3, "Tommygun"}, {4, "Elvish Longbow"},
  {5, "Shotgun"}, {6, "Dragon Hand"}, {7, "Reanimator"}, {8, "Death Ray"}, {12, "Evil Helmet"}, {80, "Rayman Fist"}
}

local function punchName(id)
  for _, p in ipairs(PUNCH_PRESETS) do
    if p[1] == id then
      return p[2]
    end
  end
  return nil
end

local function setPunchEffect(id)
  id = floor(tonumber(id) or -1)
  if id < 0 or id > 255 then
    log("`4Punch ID tidak valid (0-255)")
    return false
  end
  cfg.punch_effect = id
  X.pePending = id
  if id == 0 then
    log("`wPunch Effect: `4RESET")
    overlay("`4Punch Effect: RESET")
    return true
  end
  -- terapkan langsung lewat salinan paket state terakhir
  local me = localPlayer()
  if X.punchPkt and me and me.netid then
    local pkt = {}
    for k, v in pairs(X.punchPkt) do
      pkt[k] = v
    end
    pkt.netid = tonumber(me.netid)
    pkt.dropped = id
    if pkt.punchid ~= nil then
      pkt.punchid = id
    end
    if me.pos then
      pkt.x, pkt.y = me.pos.x, me.pos.y
    end
    pcall(SendPacketRaw, true, pkt)
  end
  local msg = "`2Punch Effect: `w" .. (punchName(id) or ("ID #" .. id))
  log("`w" .. msg)
  overlay(msg)
  return true
end

-- ================= SKIN =================
local function setSkinRGB(r, g, b, a)
  local function ch(v, default)
    v = tonumber(v)
    if not v then
      return default
    end
    if v > 1 then
      v = floor(v + 0.5)
    else
      v = floor(v * 255 + 0.5)
    end
    if v < 0 then
      v = 0
    end
    if v > 255 then
      v = 255
    end
    return v
  end
  local rr, gg, bb = ch(r, 255), ch(g, 255), ch(b, 255)
  a = tonumber(a)
  local tr = 0
  if a then
    tr = a > 1 and floor(255 - a + 0.5) or floor((1.0 - a) * 255 + 0.5)
    if tr < 0 then
      tr = 0
    end
    if tr > 255 then
      tr = 255
    end
  end
  cfg.rainbow_skin, cfg.blink_skin = false, false
  refreshThreads()
  pcall(SendPacket, 2, string.format("action|dialog_return\ndialog_name|skinpicker\nred|%d\ngreen|%d\nblue|%d\ntransparency|%d\n", rr, gg, bb, tr))
  local msg = string.format("`2[Skin] `wR:`4%d `wG:`2%d `wB:`1%d", rr, gg, bb)
  log(msg)
  overlay(msg)
end

local function setBlinkSkin(on)
  cfg.blink_skin = on and true or false
  if cfg.blink_skin then
    cfg.rainbow_skin = false
  end
  refreshThreads()
  log("`wBlink Skin: " .. stateText(cfg.blink_skin))
  overlay("`wBlink Skin: " .. stateText(cfg.blink_skin))
end

-- ================= CHAMPAGNE =================
local function useChampagne()
  local stock = itemCount(ITEM.CHAMPAGNE)
  if stock and stock <= 0 then
    overlay("`4Tidak ada Champagne di inventory")
    return false
  end
  local me = localPlayer()
  if not me or not me.pos then
    return false
  end
  pcall(SendPacketRaw, false, {type = 3, value = ITEM.CHAMPAGNE, px = floor(me.pos.x / 32), py = floor(me.pos.y / 32), x = me.pos.x, y = me.pos.y})
  overlay("`2Pakai 1 Champagne")
  return true
end

-- saat memukul roulette wheel: pakai champagne dulu, lalu kirim pukulannya lagi
local function autoChamp(p)
  if not cfg.auto_champ or X.champResend or p.value ~= 18 or p.px == nil or p.py == nil then
    return false
  end
  local ok, tile = pcall(GetTile, p.px, p.py)
  if not ok or type(tile) ~= "table" or (tile.fg ~= ITEM.ROULETTE and tile.bg ~= ITEM.ROULETTE) then
    return false
  end
  if nowMs() - X.champAt < 400 then
    return true
  end
  if not useChampagne() then
    log("`4[Auto Champ] Champagne habis, wheel dipukul langsung")
    return false
  end
  X.champAt = nowMs()
  local copy = {}
  for k, v in pairs(p) do
    copy[k] = v
  end
  RunThread(function()
    Sleep(180)
    X.champResend = true
    pcall(SendPacketRaw, false, copy)
    X.champResend = false
  end)
  return true
end

-- ================= CLICK DROP / CLICK TRASH =================
local function selectedItem()
  if type(GetItemSelected) == "function" then
    local ok, v = pcall(GetItemSelected)
    v = ok and tonumber(v) or 0
    if v and v ~= 0 then
      return v
    end
  end
  local function fromInfo(fnName)
    if type(_G[fnName]) ~= "function" then
      return 0
    end
    local ok, info = pcall(_G[fnName])
    if ok and type(info) == "table" then
      local v = tonumber(info.selected) or (type(info.backpack) == "table" and tonumber(info.backpack.selected)) or 0
      if v ~= 0 then
        return v
      end
    end
    return 0
  end
  local v = fromInfo("GetPlayerItems")
  if v ~= 0 then
    return v
  end
  return fromInfo("GetPlayerInfo")
end

-- ================= LOCK CONVERT & BANK =================
local function convertBlackToBlue()   -- 1 Black -> 100 BGL
  if (itemCount(ITEM.BLACK_GEM_LOCK) or 0) < 1 then
    dropMsg("`4Black Gem Lock tidak cukup (butuh 1)")
    return false
  end
  pcall(SendPacket, 2, "action|dialog_return\ndialog_name|info_box\nbuttonClicked|make_bluegl\n")
  log("`2Convert 1 Black -> 100 BGL")
  return true
end

local function convertBlueToBlack()   -- 100 BGL -> 1 Black
  if (itemCount(ITEM.BLUE_GEM_LOCK) or 0) < 100 then
    dropMsg("`4BGL tidak cukup (butuh 100)")
    return false
  end
  convertBGLtoBlack()
  log("`2Convert 100 BGL -> 1 Black")
  return true
end

local function bankDeposit(n)
  n = floor(tonumber(n) or 0)
  if n <= 0 then
    n = (itemCount(ITEM.BLACK_GEM_LOCK) or 0) * 100 + (itemCount(ITEM.BLUE_GEM_LOCK) or 0)
    if n <= 0 then
      dropMsg("`4Tidak ada BGL / Black untuk di-deposit")
      return false
    end
  end
  pcall(SendPacket, 2, "action|dialog_return\ndialog_name|bank_deposit\nbgl_count|" .. n .. "\n")
  log("`2Deposit " .. n .. " BGL ke bank")
  return true
end

local function bankWithdraw(n)
  n = floor(tonumber(n) or 0)
  if n <= 0 then
    dropMsg("`4Usage: /wt <jumlah BGL>  (contoh /wt 50)")
    return false
  end
  pcall(SendPacket, 2, "action|dialog_return\ndialog_name|bank_withdraw\nbgl_count|" .. n .. "\n")
  log("`2Withdraw " .. n .. " BGL dari bank")
  return true
end

-- total kekayaan: inventory + saldo bank
local function showModal()
  local wl = (itemCount(ITEM.BLACK_GEM_LOCK) or 0) * 1000000
    + ((itemCount(ITEM.BLUE_GEM_LOCK) or 0) + X.bank) * 10000
    + (itemCount(ITEM.DIAMOND_LOCK) or 0) * 100
    + (itemCount(ITEM.WORLD_LOCK) or 0)
  local msg = "`wTotal Wealth: `b" .. Host.hostFmtWL(wl) .. " `w(bank: " .. X.bank .. " BGL)"
  if type(GetItemCount) ~= "function" then
    msg = "`4Total Wealth butuh GetItemCount, tidak tersedia di executor"
  end
  log(msg)
  overlay(msg)
end

-- mode "dl" = wrench telephone beli DL, "bgl" = beli BGL, "conv" = 100 DL -> 1 BGL
local function setTelephone(mode, on)
  cfg.tele_buy_dl, cfg.tele_buy_bgl, cfg.tele_convert = false, false, false
  if on then
    if mode == "dl" then
      cfg.tele_buy_dl = true
    elseif mode == "bgl" then
      cfg.tele_buy_bgl = true
    else
      cfg.tele_convert = true
    end
  end
  local names = {dl = "Beli DL dari Telephone", bgl = "Beli BGL dari Telephone", conv = "Convert 100 DL -> 1 BGL (Telephone)"}
  log("`w" .. (names[mode] or mode) .. ": " .. stateText(on and true or false))
  overlay("`w" .. (names[mode] or mode) .. ": " .. stateText(on and true or false))
end

-- dialog telephone dibuka -> langsung kirim aksi sesuai mode
local function telephoneDialog(dlg)
  if not (cfg.tele_buy_dl or cfg.tele_buy_bgl or cfg.tele_convert) then
    return false
  end
  if not (dlg:find("`wTelephone", 1, true) or dlg:find("end_dialog|telephone", 1, true)) then
    return false
  end
  local tx = tonumber(dlg:match("x|(%d+)")) or tonumber(dlg:match("embed_data|x|(%d+)"))
  local ty = tonumber(dlg:match("y|(%d+)")) or tonumber(dlg:match("embed_data|y|(%d+)"))
  if not tx or not ty then
    -- cari telephone terdekat
    local ok, tiles = pcall(GetTiles)
    if ok and type(tiles) == "table" then
      local me = localPlayer()
      local mx = me and me.pos and floor(me.pos.x / 32) or 0
      local my = me and me.pos and floor(me.pos.y / 32) or 0
      local best, bestD = nil, math.huge
      for _, t in pairs(tiles) do
        if t and (t.fg == ITEM.TELEPHONE or t.bg == ITEM.TELEPHONE) and t.x and t.y then
          local d = abs(t.x - mx) + abs(t.y - my)
          if d < bestD then
            best, bestD = t, d
          end
        end
      end
      if best then
        tx, ty = best.x, best.y
      end
    end
  end
  if not tx or not ty then
    return false
  end
  local button = cfg.tele_buy_bgl and "bglconvert2" or (cfg.tele_convert and "bglconvert" or "dlconvert")
  pcall(SendPacket, 2, "action|dialog_return\ndialog_name|telephone\nnum|53785|\nx|" .. tx .. "|\ny|" .. ty .. "|\nbuttonClicked|" .. button .. "\n")
  local msg = cfg.tele_buy_bgl and "`2Beli BGL lewat telephone" or (cfg.tele_convert and "`2Convert 100 DL -> 1 BGL" or "`2Beli 1 DL (100 WL) lewat telephone")
  overlay(msg)
  log(msg)
  return true
end

-- ================= SHOW MODAL (inventory player) =================
local function fmtMod(wl)
  wl = floor(tonumber(wl) or 0)
  if wl >= 1000000 then
    return string.format("%.2f BLACK", wl / 1000000)
  end
  if wl >= 10000 then
    return string.format("%.2f BGL", wl / 10000)
  end
  if wl >= 100 then
    return string.format("%.2f DL", wl / 100)
  end
  return wl .. " WLs"
end

local function parseInventory(dlg)
  local name = dlg:match("|big|.-([^|\r\n]+)'s%s*Inventory") or dlg:match("|small|.-([^|\r\n]+)'s%s*Inventory")
    or dlg:match("([^|\r\n]+)'s%s*Inventory") or "Unknown"
  name = X.plainName(name):gsub("^%s+", ""):gsub("%s+$", "")
  local function num(s)
    return tonumber((tostring(s or ""):gsub(",", "")):match("(%d+)")) or 0
  end
  local cnt = {[ITEM.BLACK_GEM_LOCK] = 0, [ITEM.BLUE_GEM_LOCK] = 0, [ITEM.DIAMOND_LOCK] = 0, [ITEM.WORLD_LOCK] = 0}
  local champ, bank = 0, num(dlg:match("Blue Gem Locks in the Bank:.-([%d,]+)"))
  for line in dlg:gmatch("[^\r\n]+") do
    for id in pairs(cnt) do
      local v = num(line:match("|" .. id .. "|([%d,]+)"))
      if v > cnt[id] then
        cnt[id] = v
      end
    end
    if line:find("Champagne", 1, true) then
      champ = math.max(champ, num(line:match("|%d+|([%d,]+)")))
    end
  end
  local bgl = cnt[ITEM.BLUE_GEM_LOCK] + bank
  local total = cnt[ITEM.BLACK_GEM_LOCK] * 1000000 + bgl * 10000 + cnt[ITEM.DIAMOND_LOCK] * 100 + cnt[ITEM.WORLD_LOCK]
  return {name = name, total = total, champ = champ, bank = bank}
end

-- ================= RE-PULL =================
local function repullLast()
  local t = X.lastPull
  if not t then
    overlay("`4[Repull] Belum ada player yang di-pull")
    return false
  end
  if currentWorld() == "-" then
    overlay("`4[Repull] Masuk world dulu")
    return false
  end
  local ok, list = pcall(GetPlayerList)
  if not ok or type(list) ~= "table" then
    return false
  end
  local p
  for _, q in pairs(list) do
    if tonumber(q.netid) == t.netid then
      local uid = floor(tonumber(q.userid) or 0)
      if (t.userid or 0) <= 0 or uid == t.userid then
        p = q
        break
      end
    end
  end
  if not p and (t.userid or 0) > 0 then
    for _, q in pairs(list) do
      if floor(tonumber(q.userid) or 0) == t.userid then
        p = q
        break
      end
    end
  end
  if not p or not tonumber(p.netid) then
    overlay("`4[Repull] " .. tostring(t.name) .. " tidak ada di world")
    return false
  end
  X.lastPull = {netid = tonumber(p.netid), userid = floor(tonumber(p.userid) or t.userid or 0), name = X.plainName(p.name or t.name)}
  wrenchAction(X.lastPull.netid, "pull")
  overlay("`2[Repull] `wPull " .. X.lastPull.name)
  return true
end

-- ================= CALCULATOR =================
local function fmtNum(v)
  v = tonumber(v) or 0
  local neg = v < 0
  v = floor(abs(v) * 1000000 + 0.5) / 1000000
  local ip = floor(v)
  local s = tostring(ip):reverse():gsub("(%d%d%d)", "%1."):reverse()
  s = s:gsub("^%.", "")
  local frac = v - ip
  if frac > 0 then
    local f = (string.format("%.6f", frac):match("^0%.(%d+)$") or ""):gsub("0+$", "")
    if f ~= "" then
      s = s .. "," .. f
    end
  end
  return (neg and "-" or "") .. s
end

-- "1.500" / "1,500" = 1500, "1.5" / "1,5" = 1.5, "1.000.000" = 1000000, "1.500,5" = 1500.5
local function parseCalcNum(s)
  s = tostring(s or ""):gsub("%s+", "")
  if s == "" or not s:match("^%d[%d%.,]*$") then
    return nil
  end
  local _, nd = s:gsub("%.", "")
  local _, nc = s:gsub(",", "")
  if nd > 0 and nc > 0 then
    -- pemisah yang paling akhir = desimal
    local dec = s:match("([%.,])%d*$")
    local thou = dec == "." and "," or "."
    s = s:gsub("%" .. thou, "")
    s = s:gsub(",", ".")
  elseif nd + nc > 1 then
    s = s:gsub("[%.,]", "")                   -- lebih dari satu pemisah sejenis = ribuan
  elseif nd + nc == 1 then
    local a, b = s:match("^(%d+)[%.,](%d*)$")
    if #b == 3 and #a <= 3 and a ~= "0" then
      s = a .. b
    else
      s = a .. "." .. b
    end
  end
  return tonumber(s)
end

local function calcRun(expr)
  local a, op, b = tostring(expr or ""):gsub("^%s+", ""):gsub("%s+$", ""):match("^([%d%.,%s]+)([%+%-%*/xX])([%d%.,%s]+)$")
  if not a then
    X.calcResult = "`4Format salah: 28x28 / 12.5+5 / 100/3"
    return false
  end
  local x, y = parseCalcNum(a), parseCalcNum(b)
  if not x or not y then
    X.calcResult = "`4Angka tidak valid"
    return false
  end
  op = (op == "x" or op == "X") and "x" or op
  local r
  if op == "+" then
    r = x + y
  elseif op == "-" then
    r = x - y
  elseif op == "x" then
    r = x * y
  elseif y == 0 then
    X.calcResult = "`4Tidak bisa dibagi 0"
    return false
  else
    r = x / y
  end
  X.calcResult = "`e[Calcu] `w" .. fmtNum(x) .. " " .. op .. " " .. fmtNum(y) .. " `7= `2" .. fmtNum(r)
  log(X.calcResult)
  overlay(X.calcResult)
  return true
end

-- ================= MAG SCAN =================
local function magSummary()
  local sum, order = {}, {}
  for _, m in ipairs(X.mag.mags) do
    if not m.failed and m.id ~= 0 then
      if not sum[m.id] then
        sum[m.id] = {name = m.name, stock = 0, count = 0}
        order[#order + 1] = m.id
      end
      sum[m.id].stock = sum[m.id].stock + m.stock
      sum[m.id].count = sum[m.id].count + 1
    end
  end
  table.sort(order, function(p, q)
    return sum[p].stock > sum[q].stock
  end)
  return sum, order
end

local function magScanExport()
  if #X.mag.mags == 0 then
    overlay("`4[MagScan] Belum ada hasil scan")
    return false
  end
  local sum, order = magSummary()
  local lines = {"Magplant scan - " .. X.mag.world .. " - " .. os.date("%Y-%m-%d %H:%M"), ""}
  for i, id in ipairs(order) do
    lines[#lines + 1] = string.format("%2d. %s (ID %d): %d di %d magplant", i, X.plainName(sum[id].name), id, sum[id].stock, sum[id].count)
  end
  lines[#lines + 1] = ""
  lines[#lines + 1] = "Per magplant:"
  for _, m in ipairs(X.mag.mags) do
    lines[#lines + 1] = string.format("(%d, %d) %s: %s", m.x or 0, m.y or 0, X.plainName(m.name or "?"), m.failed and "no reply" or tostring(m.stock or 0))
  end
  local ok = pcall(function()
    local f = assert(io.open("BotHax_magscan_" .. (X.mag.world ~= "-" and X.mag.world or "world"):gsub("[^%w_-]", "") .. ".txt", "w"))
    f:write(table.concat(lines, "\n"), "\n")
    f:close()
  end)
  if ok then
    log("`2[MagScan] Hasil scan diekspor")
    overlay("`2[MagScan] Hasil scan diekspor")
  else
    log("`4[MagScan] Gagal menulis file")
    overlay("`4[MagScan] Gagal menulis file")
  end
  return ok
end

local function magScanStart()
  if X.mag.running then
    overlay("`e[MagScan] Sedang scan...")
    return false
  end
  local ok, tiles = pcall(GetTiles)
  if not ok or type(tiles) ~= "table" then
    overlay("`4[MagScan] Masuk world dulu")
    return false
  end
  local list = {}
  for _, t in pairs(tiles) do
    if t and t.fg == 5638 and t.x and t.y then
      list[#list + 1] = {x = t.x, y = t.y}
    end
  end
  if #list == 0 then
    overlay("`4[MagScan] Tidak ada Magplant 5000 di world ini")
    return false
  end
  table.sort(list, function(a, b)
    if a.y == b.y then
      return a.x < b.x
    end
    return a.y < b.y
  end)
  X.mag.mags, X.mag.world, X.mag.running = {}, currentWorld(), true
  overlay("`2[MagScan] `wScan `e" .. #list .. " `wMagplant...")
  RunThread(function()
    for i, m in ipairs(list) do
      if not X.mag.running or currentWorld() ~= X.mag.world then
        break
      end
      X.mag.waiting, X.mag.cur = true, m
      pcall(SendPacketRaw, false, {type = 3, value = 32, x = m.x * 32, y = m.y * 32, px = m.x, py = m.y, netid = 0, state = 0})
      local waited = 0
      while X.mag.waiting and waited < 1500 do
        Sleep(50)
        waited = waited + 50
      end
      if X.mag.waiting then
        X.mag.waiting = false
        X.mag.mags[#X.mag.mags + 1] = {x = m.x, y = m.y, stock = 0, id = 0, name = "No Response", failed = true}
      end
      if i % 5 == 0 then
        overlay("`2[MagScan] `w" .. i .. "/" .. #list)
      end
      Sleep(120)
    end
    X.mag.waiting, X.mag.running = false, false
    local sum, order = magSummary()
    log("`2[MagScan] `w" .. #X.mag.mags .. " magplant di " .. X.mag.world .. ", " .. #order .. " jenis item:")
    for i, id in ipairs(order) do
      if i > 15 then
        break
      end
      log(string.format("`w%2d. %s (ID %d): `2%d `wdi %d magplant", i, X.plainName(sum[id].name), id, sum[id].stock, sum[id].count))
    end
    overlay("`2[MagScan] selesai: " .. #order .. " jenis item")
  end)
  return true
end

-- balasan dialog magplant saat scan
local function magScanDialog(dlg)
  local M = X.mag
  if not M.running or not M.waiting or type(dlg) ~= "string" then
    return false
  end
  local plain = dlg:gsub("`.", "")
  if not (dlg:find("magplant_edit", 1, true) or plain:upper():find("MAGPLANT", 1, true)) then
    return false
  end
  local e = {
    x = M.cur and M.cur.x or 0, y = M.cur and M.cur.y or 0,
    stock = tonumber((plain:match("Stock:%s*([%d,]+)") or "0"):gsub(",", ""), 10) or 0,
    id = 0, name = "Empty"
  }
  for id in dlg:gmatch("add_label_with_icon|[^|]*|[^|]*|[^|]*|(%-?%d+)|") do
    local v = tonumber(id)
    if v and v ~= 5638 and v ~= 0 then
      e.id = v
      break
    end
  end
  if e.id ~= 0 then
    local ok, info = pcall(GetItemInfo, e.id)
    e.name = (ok and type(info) == "table" and info.name and info.name ~= "") and info.name or ("Item #" .. e.id)
  end
  if plain:lower():find("disabled", 1, true) then
    e.disabled = true
  end
  M.mags[#M.mags + 1] = e
  M.waiting = false
  return true
end

-- ================= MISC =================
local function relog()
  local w = currentWorld()
  if w == "-" then
    overlay("`4Tidak bisa relog: belum masuk world")
    return false
  end
  overlay("`aRelog ke world `2" .. w)
  -- keluar world dulu, lalu masuk lagi (dicoba sampai 3 kali)
  RunThread(function()
    pcall(SendPacket, 3, "action|quit_to_exit")
    Sleep(2000)
    for _ = 1, 3 do
      pcall(SendPacket, 3, "action|join_request\nname|" .. w .. "\ninvitedWorld|0")
      Sleep(5000)
      if currentWorld():upper() == w:upper() then return end
    end
    log("`4Gagal masuk lagi ke " .. w)
  end)
  return true
end

local function showPing()
  local ok, p = pcall(GetPing)
  local ping = ok and floor(tonumber(p) or 0) or 0
  local col = ping <= 90 and "`2" or (ping <= 180 and "`9" or "`4")
  local msg = "`aFPS: `2" .. ui.fps .. " `a| Ping: " .. col .. ping .. " ms"
  log(msg)
  overlay(msg)
  return ping
end

local function setFpsLimit(n)
  n = floor(tonumber(n) or -1)
  if n < 0 then
    log("`4FPS limit tidak valid")
    return false
  end
  cfg.fps_limit = n
  X.peFps = n
  if type(SetFPSLimit) == "function" then
    pcall(SetFPSLimit, n)
    log("`wFPS limit: " .. (n == 0 and "tanpa batas" or n))
    overlay("`wFPS limit: " .. (n == 0 and "tanpa batas" or n))
  else
    log("`8SetFPSLimit tidak tersedia di executor")
  end
  return true
end

-- thread yang jalan / berhenti sesuai config fitur tambahan
local function refreshExtraThreads()
  restartThread("clickitem", cfg.click_drop or cfg.click_trash, function()
    local last = selectedItem()
    while cfg.click_drop or cfg.click_trash do
      local id = selectedItem()
      if id ~= 0 and id ~= last then
        last = id
        local isLock = X.LOCKS[id] == true
        if id ~= 18 and id ~= 32 then
          if cfg.click_drop then
            if not isLock then
              pcall(SendPacket, 2, "action|drop\n|itemID|" .. id)
            end
          elseif cfg.click_trash and not isLock then
            pcall(SendPacket, 2, "action|trash\n|itemID|" .. id)
          end
        end
      elseif id == 0 then
        last = 0
      end
      Sleep(55)
    end
  end)
  -- ping tag: update angka ping di nama sendiri tiap detik
  restartThread("pingtag", cfg.ping_tag, function()
    local me = localPlayer()
    if me and me.netid then
      applyName(tonumber(me.netid))
    end
    Sleep(1000)
  end)
  -- v1.7.2: auto cek gems - umumkan gems yang keluar dari hasil break chandelier
  restartThread("gemauto", cfg.gem_auto, gemAutoLoop)
end

-- hotkey disimpan sebagai "key|cmd|1~key|cmd|0"
local function hotkeyEncode()
  local parts = {}
  for _, h in ipairs(cfg.hotkeys) do
    local cmd = tostring(h.cmd or ""):gsub("[|%c~]", " ")
    parts[#parts + 1] = tostring(floor(tonumber(h.key) or 0)) .. "|" .. cmd .. "|" .. (h.enabled and "1" or "0")
  end
  return table.concat(parts, "~")
end

local function hotkeyDecode(str)
  local out = {}
  for slot in tostring(str or ""):gmatch("[^~]+") do
    local k, cmd, en = slot:match("^(%d*)|([^|]*)|([01])$")
    if k then
      out[#out + 1] = {key = tonumber(k) or 0, cmd = cmd, enabled = en == "1"}
    end
  end
  while #out < 8 do
    out[#out + 1] = {key = 0, cmd = "", enabled = false}
  end
  return out
end

-- perintah baru yang punya argumen. true kalau perintah sudah ditangani.
local function execExtra(text, cmd)
  -- /pe <id | nama | off>
  local pe = text:match("^%s*/pe%s+(.-)%s*$") or text:match("^%s*/punch%s+(.-)%s*$")
  if pe then
    local id = tonumber(pe:match("^(%d+)$"))
    if not id then
      local n = pe:lower():gsub("%s+", "")
      if n == "off" or n == "reset" or n == "normal" then
        id = 0
      elseif n:find("rayman", 1, true) then
        id = 80
      elseif n:find("visor", 1, true) or n:find("cyclop", 1, true) or n:find("laser", 1, true) then
        id = 1
      elseif n:find("hbow", 1, true) or n:find("heart", 1, true) then
        id = 2
      elseif n:find("shotgun", 1, true) then
        id = 5
      elseif n:find("tommy", 1, true) or n:find("gun", 1, true) or n:find("bullet", 1, true) then
        id = 3
      elseif n:find("elvish", 1, true) or n:find("longbow", 1, true) then
        id = 4
      elseif n:find("dragon", 1, true) or n:find("flame", 1, true) or n:find("fire", 1, true) then
        id = 6
      elseif n:find("reanim", 1, true) then
        id = 7
      elseif n:find("death", 1, true) or n:find("ray", 1, true) then
        id = 8
      elseif n:find("evil", 1, true) or n:find("helmet", 1, true) or n:find("space", 1, true) then
        id = 12
      end
    end
    if not id or id < 0 or id > 255 then
      log("`4Punch ID tidak valid. Usage: /pe <0-255 | nama>  (0 = normal)")
      return true
    end
    setPunchEffect(id)
    return true
  end
  -- /setskin <r> <g> <b> [a]
  local r, g, b, a = text:match("^%s*/setskin%s+(%d+)%s+(%d+)%s+(%d+)%s*(%d*)")
  if r then
    setSkinRGB(r, g, b, a ~= "" and a or nil)
    return true
  end
  -- /calcu <a><op><b>
  local expr = text:match("^%s*/calcu%s+(.+)$") or text:match("^%s*/calc%s+(.+)$")
  if expr then
    calcRun(expr)
    return true
  end
  -- /dp <bgl>  /wt <bgl>
  local n = cmd:match("^/dp%s+(%d+)$") or cmd:match("^/depo%s+(%d+)$") or cmd:match("^/deposit%s+(%d+)$")
  if n then
    bankDeposit(n)
    return true
  end
  n = cmd:match("^/wt%s+(%d+)$") or cmd:match("^/withdraw%s+(%d+)$")
  if n then
    bankWithdraw(n)
    return true
  end
  -- /fps <limit>
  n = cmd:match("^/fps%s+(%d+)$")
  if n then
    setFpsLimit(n)
    return true
  end
  if cmd == "/fps hud" or cmd == "/fpshud" then
    cfg.fps_hud = not cfg.fps_hud
    log("`wFPS HUD: " .. stateText(cfg.fps_hud))
    return true
  end
  if cmd == "/magscan stop" or cmd == "/mscan stop" then
    X.mag.running = false
    overlay("`4[MagScan] Dihentikan")
    return true
  end
  if cmd == "/magscan export" or cmd == "/mscan export" then
    magScanExport()
    return true
  end
  -- alias drop: /w = WL, /d = DL
  local dcmd, darg = cmd:match("^/(%a+)%s+(%d+)$")
  if dcmd == "w" then
    dropWorldLock(darg)
    return true
  end
  if dcmd == "d" then
    dropDiamondLock(darg)
    return true
  end
  return false
end

-- memproses satu baris chat seperti diketik user (dipakai hook chat & custom hotkey)
local function execChat(text)
  text = (text:gsub("^%s*/%a+", string.lower))   -- /PE, /Calcu, dll. tetap dikenali
  local cmd = text:lower():match("^%s*(.-)%s*$")
  if execExtra(text, cmd) then
    return true
  end
  -- perintah dengan argumen: /wd 100
  local dcmd, darg = cmd:match("^/(%a+)%s+(%d+)$")
  if dcmd == "wd" then dropWorldLock(darg) return true end
  if dcmd == "dd" then dropDiamondLock(darg) return true end
  if dcmd == "bd" then dropBlueGemLock(darg) return true end
  if dcmd == "bb" then dropBlackLock(darg) return true end
  if cmd == "/da" or cmd == "/dropall" or cmd == "/daw" then dropAllLocks() return true end
  local hpos = cmd:match("^/btkset%s+(%w+)$") or cmd:match("^/bjset%s+(%w+)$")
  if hpos then
    -- nama posisi lama tetap diterima
    hpos = (hpos == "p1tile" and "p1c1") or (hpos == "p2tile" and "p2c1") or hpos
    if not Host.hostSetPendingPos(hpos) then
      log("`4Posisi tidak dikenal: " .. hpos .. "  (home tax mag p1box p1c1 p1c2 p1c3 p2box p2c1 p2c2 p2c3)")
    end
    return true
  end
  -- v1.7.4 (/pos1 /pos2): simpan posisi player lewat koordinat tile di atas display box
  local pnum, px, py = cmd:match("^/pos%s*([12])%s+(%d+)%s+(%d+)$")
  if pnum then
    Host.hostSavePlayerPos(tonumber(pnum), tonumber(px), tonumber(py))
    return true
  end
  -- v1.7.5 (/stax): tax host untuk /win1 //win2 dan game bot (BTK/BJ)
  local stax = cmd:match("^/stax%s+(%d+)$")
  if stax then
    Host.setHostTax(stax)
    return true
  end
  local hmode = cmd:match("^/hostmode%s+(%a+)$")
  if hmode then
    if not Host.setHostMode(hmode) then
      log("`4Mode tidak dikenal: " .. hmode .. "  (btk / bj)")
    end
    return true
  end
  local adtext = text:match("^/hostadtext%s+(.+)$")
  if adtext then
    cfg.host_ad_text = adtext
    log("`wHost ad text: " .. adtext)
    return true
  end
  -- v1.7.12: ganti teks pesan pull chat
  local ptext = text:match("^/pullchattext%s+(.+)$")
  if ptext then
    cfg.pull_chat_text = ptext
    log("`wPull chat text: " .. ptext .. "  `8(<me> = nama kamu GetUserName, <name> = nama player yang di-pull)")
    return true
  end
  local adint = cmd:match("^/hostadset%s+(%d+)$")
  if adint then
    cfg.host_ad_interval = math.max(20, tonumber(adint) or 60)
    log("`wHost ad interval: " .. cfg.host_ad_interval .. " detik")
    return true
  end
  local amt = cmd:match("^/amount%s+(%d+)$")
  if amt then
    cfg.vend_amount = floor(tonumber(amt) or 0)
    if cfg.vend_amount < 1 then cfg.vend_amount = 1 end
    log("`wJumlah beli Punch Vend: " .. cfg.vend_amount)
    return true
  end
  -- v1.7.2: opsi Auto Cek Gems (dengan argumen)
  local gmaks = cmd:match("^/gemmaks%s+(%d+)$")
  if gmaks then
    cfg.gem_auto_maks = floor(tonumber(gmaks) or 21)
    log("`wBatas gems (MAKS): " .. cfg.gem_auto_maks .. "  `w(lebih dari ini kalah)")
    return true
  end
  local gaw, gah = cmd:match("^/gemarea%s+(%d+)%s+(%d+)$")
  if gaw and gah then
    cfg.gem_area_w = math.max(1, floor(tonumber(gaw) or 8))
    cfg.gem_area_h = math.max(1, floor(tonumber(gah) or 5))
    log("`wArea deteksi gems: " .. cfg.gem_area_w .. " x " .. cfg.gem_area_h .. " tile dari posisi kamu")
    return true
  end
  -- v1.7.3: ganti ID tile telepon yang dipukul untuk convert DL > BGL
  local tid = cmd:match("^/teleid%s+(%d+)$")
  if tid then
    cfg.tele_id = floor(tonumber(tid) or 3898)
    log("`2ID tile telepon: " .. cfg.tele_id .. " `w(pukul = auto convert DL > BGL)")
    return true
  end
  if runCommand(cmd) then
    return true   -- blok paket supaya perintah tidak terkirim ke chat
  end
  return false
end


return {
  keyName = keyName,
  sendTileEffect = sendTileEffect,
  sendFloatingNumber = sendFloatingNumber,
  playerMod = playerMod,
  worldRole = worldRole,
  decoratedName = decoratedName,
  applyName = applyName,
  refreshNames = refreshNames,
  recordSpin = recordSpin,
  removeSlave = removeSlave,
  removeAllSlaves = removeAllSlaves,
  restoreAllSlaves = restoreAllSlaves,
  setAntiSlave = setAntiSlave,
  setAntiLag = setAntiLag,
  gemsAtTile = gemsAtTile,
  gemShow = gemShow,
  gemTouch = gemTouch,
  gemPacket = gemPacket,
  gemCheckNow = gemCheckNow,
  gemTakeAll = gemTakeAll,
  punchGemCek = punchGemCek,
  convertDLtoBGL = convertDLtoBGL,
  punchName = punchName,
  setPunchEffect = setPunchEffect,
  setSkinRGB = setSkinRGB,
  setBlinkSkin = setBlinkSkin,
  useChampagne = useChampagne,
  autoChamp = autoChamp,
  selectedItem = selectedItem,
  convertBlackToBlue = convertBlackToBlue,
  convertBlueToBlack = convertBlueToBlack,
  bankDeposit = bankDeposit,
  bankWithdraw = bankWithdraw,
  showModal = showModal,
  setTelephone = setTelephone,
  telephoneDialog = telephoneDialog,
  fmtMod = fmtMod,
  parseInventory = parseInventory,
  repullLast = repullLast,
  fmtNum = fmtNum,
  parseCalcNum = parseCalcNum,
  calcRun = calcRun,
  magSummary = magSummary,
  magScanExport = magScanExport,
  magScanStart = magScanStart,
  magScanDialog = magScanDialog,
  relog = relog,
  showPing = showPing,
  setFpsLimit = setFpsLimit,
  refreshExtraThreads = refreshExtraThreads,
  hotkeyEncode = hotkeyEncode,
  hotkeyDecode = hotkeyDecode,
  execExtra = execExtra,
  execChat = execChat,
  PUNCH_PRESETS = PUNCH_PRESETS
}
end)()


-- ================= COMMANDS =================
local function help()
  log("`9Perintah FREE SCRIPT:")
  for _, line in ipairs({
    "`w/modfly      - toggle ModFly (noclip)",
    "`w/ghost       - toggle Ghost Mode",
    "`w/collect     - toggle Auto Collect",
    "`w/pc          - toggle Punch Collect (pukul tile gems/item = diambil otomatis)",
    "`w/antipickup  - toggle Anti Pickup",
    "`w/pullall     - pull semua player di world",
    "`w/autopull    - pull otomatis player yang masuk (admin dilewati)",
    "`w/wp /wk /wb  - wrench = pull / kick / world ban",
    "`w/reme        - toggle label hasil spin roulette (Reme)",
    "`w/leme        - toggle label spin Leme",
    "`w/qeme        - toggle label spin Qeme",
    "`w/btk          - mulai game BTK (host)",
    "`w/btk check    - hitung gems & tentukan pemenang BTK",
    "`w/btk drop     - bayar pemenang (ketik 2x untuk konfirmasi)",
    "`w/btk stop     - batalkan game, taruhan dikembalikan (ketik 2x)",
    "`w/btk stats    - statistik host",
    "`w/btkset       - setup terpandu 8 tile (pukul tile satu per satu)",
    "`w/btkset <pos> - set satu posisi lalu pukul tile: home tax mag p1box p1c1 p1c2 p1c3 p2box p2c1 p2c2 p2c3",
    "`w/bj           - mulai game BJ (host)",
    "`w/pos1 /pos2  - simpan posisi player BJ: berdiri di atas display box-nya lalu ketik",
    "`w/take        - ambil taruhan P1 & P2 (tile player + display box) ke inventory",
    "`w/win1 /win2  - drop pot dipotong tax ke tile pemenang 1 / 2 (host manual)",
    "`w/stax <persen> - set tax host: /stax 5 = 5% (pot 10000 WL -> tax 500, bayar 9500)",
    "`w/winreset     - buang pot yang belum dibayar (round batal / dibayar manual)",
    "`w/starthost    - auto host 3 ronde chand: ambil taruhan, cek gems (maks 21), bayar pemenang",
    "`w/stophost    - stop start host (taruhan yang sedang dipegang dikembalikan)",
    "`w/cek         - cek gems: tile P1 vs P2 kalau /pos1 /pos2 diset, kalau tidak kiri/kanan",
    "`w/menu        - buka menu FREE SCRIPT ( Social Portal juga jadi UI FREE SCRIPT )",
    "`w/bjstop      - batalkan game BJ (taruhan dikembalikan)",
    "`w/autohost     - toggle Auto Host (mulai / cek / bayar otomatis)",
    "`w/hostmode btk|bj - mode untuk Auto Host",
    "`w/hostad       - toggle iklan host otomatis",
    "`w/hostadtext <teks> /hostadset <detik> - isi & jeda iklan host",
    "`w/autospam     - toggle Auto Spam (multi-slot)",
    "`w/startspam    - nyalakan Auto Spam",
    "`w/stopspam     - matikan Auto Spam",
    "`w/takechat    - toggle pesan chat saat ambil lock: manual / auto collect ( semua player lihat )",
    "`w/pullchat    - toggle pesan chat saat pull player, contoh \"XyrF Gas Juragan?\" ( semua player lihat )",
    "`w/pullchattext <teks> - ganti teks pesan pull: <me> = nama kamu, <name> = nama player yang di-pull",
    "`w/pvb         - toggle Punch Vend to Buy (pukul vend = beli)",
    "`w/pvbchat     - toggle chat pembelian vend: \"Berhasil Membeli <item> <jumlah>\" (semua player lihat)",
    "`w/amount <n>  - ubah jumlah beli Punch Vend",
    "`w/wd <jumlah> - drop World Lock (otomatis pecah BGL/DL)",
    "`w/dd <jumlah> - drop Diamond Lock (otomatis pecah BGL)",
    "`w/bd <jumlah> - drop Blue Gem Lock (otomatis pecah Black)",
    "`w/bb <jumlah> - drop Black Gem Lock",
    "`w/da          - drop semua lock di inventory",
    "`w/res         - respawn",
    "`w/ui          - buka/tutup UI",
    "`w--- v1.7 ---",
    "`w/lewa /sleme /ceme /hol /allmode - label spin lainnya, /holr = reset hitungan HOL",
    "`w/sspin /achamp /cmp - teks spin singkat, auto champagne, pakai champagne",
    "`w/tp /tpset /gemdetect /autogems /pe <id> /setskin <r> <g> <b> /blinkskin /antilag /slave",
    "`w/titles /spintitle /pingtag /bsdb /smodal - name tag, block SDB, modal player",
    "`w/blue /black /cbgl /buydl /buybgl /bank /dp /wt <bgl> /modal - lock, bank, telephone",
    "`w/cdrop /ft - klik item di inventory = drop / trash   (fist, wrench, lock dilewati)",
    "`w/wrp /wrk /wrb /repull /cp - wrench mode, pull ulang player terakhir",
    "`w/calcu 28x28 /hotkey /magscan /fps <n> /fpshud /myfps /ping /rl",
    "`w--- v1.7.2 (Auto Cek Gems) ---",
    "`w/autogems    - auto deteksi gems hasil break chand: angka di tile + Kiri/Kanan = WIN",
    "`w/gemchat     - toggle umum hasil gems di chat (semua player lihat)",
    "`w/gemmode     - tinggi (terbanyak menang) / rendah (terkecil menang)",
    "`w/gemmaks <n> - batas kalah (default 21)   /gemarea <w> <h> - area deteksi dari posisi kamu",
    "`w/pcek        - pukul tile = umumkan gems yang drop di tile itu (semua player lihat)",
    "`w--- v1.7.3 ---",
    "`w/wr          - wrench blok = cek gems, wrench tile kosong = convert semua DL > BGL",
    "`w/cek /gems  - cek gems yang terlihat sekarang / ambil semua gems di sekitar",
    "`w/convert     - convert semua DL jadi BGL (kelipatan 100 DL)",
    "`w/idchand     - simpan ID chandelier lain: pasang 1 chand setelah /idchand",
    "`w/teleid <id> - id tile telepon (pukul = convert)   /gembaris - wrench hitung per baris",
    "`w/tag         - tambah tag BotHax di depan chat   /menu - buka menu dialog game",
    "`oHotkey: INSERT = UI, HOME = ModFly, END = Auto Collect"
  }) do
    log(line)
  end
end

runCommand = function(cmd)
  if cmd == "/bh" or cmd == "/bothax" then
    local d = {"set_default_color|`o", "add_label_with_icon|big|`wMenu Perintah``|left|242|", "add_spacer|small|"}
    local function judul(t) d[#d + 1] = "add_spacer|small|"; d[#d + 1] = "add_label|big|`w" .. t .. "``|left|" end
    local function baris(c, k) d[#d + 1] = "add_smalltext|`4-> `2" .. c .. " `9[" .. k .. "]``|left|" end
    judul("Gerak & Pemain:")
    baris("/modfly /ghost", "ModFly, Ghost")
    baris("/collect /pc /antipickup", "Auto collect, punch collect, anti pickup")
    baris("/pullall /autopull /repull", "Pull pemain")
    baris("/wp /wk /wb", "Wrench pull, kick, ban")
    baris("/res", "Respawn")
    baris("/rl", "Keluar world lalu masuk lagi")
    judul("Lock & Vend:")
    baris("/wd /dd /bd /bb {jumlah}", "Drop lock")
    baris("/da", "Drop semua lock")
    baris("/blue /black /cbgl", "Convert lock")
    baris("/bank /dp", "Bank")
    baris("/pvb /amount {n}", "Punch Vend to Buy")
    judul("Lainnya:")
    baris("/autospam /startspam /stopspam", "Auto spam")
    baris("/ping /fps {n} /fpshud", "Ping dan FPS")
    baris("/ui /menu", "Buka UI dan menu tombol")
    d[#d + 1] = "add_quick_exit|"
    d[#d + 1] = "end_dialog|bothax_help|Tutup||"
    pcall(SendVariantList, {[0] = "OnDialogRequest", [1] = table.concat(d, "\n") .. "\n"}, -1)
  elseif cmd == "/modfly" or cmd == "/mf" then
    setModfly(not cfg.modfly)
  elseif cmd == "/ghost" or cmd == "/gh" then
    toggleGhost()
  elseif cmd == "/collect" or cmd == "/c" then
    cfg.auto_collect = not cfg.auto_collect
    refreshThreads()
    log("`wAuto Collect: " .. stateText(cfg.auto_collect))
  elseif cmd == "/pc" or cmd == "/punchcollect" then
    cfg.punch_collect = not cfg.punch_collect
    log("`wPunch Collect: " .. stateText(cfg.punch_collect) .. " `w(pukul tile yang ada gems/item = diambil otomatis)")
    overlay("`wPunch Collect: " .. stateText(cfg.punch_collect))
  elseif cmd == "/antipickup" or cmd == "/ap" then
    cfg.anti_pickup = not cfg.anti_pickup
    log("`wAnti Pickup: " .. stateText(cfg.anti_pickup))
  elseif cmd == "/reme" then
    toggleSpinMode("reme")
  elseif cmd == "/leme" then
    toggleSpinMode("leme")
  elseif cmd == "/qeme" then
    toggleSpinMode("qeme")
  elseif cmd == "/bj" then
    Host.hostStart("BJ")
  elseif cmd == "/bjstop" or cmd == "/bjcancel" then
    Host.hostCancel()
  elseif cmd == "/btk" then
    Host.hostStart("BTK")
  elseif cmd == "/btk check" then
    Host.hostManualCheck()
  elseif cmd == "/btk drop" then
    Host.hostManualDrop()
  elseif cmd == "/btk stop" or cmd == "/btk end" or cmd == "/btk reset" then
    Host.hostManualEnd()
  elseif cmd == "/btk stats" then
    log(string.format("`wStatistik host: `2%d game`w | tax `2%s`w | volume `2%s`w | refund `e%d",
      Host.st.stats.games, Host.hostFmtWL(Host.st.stats.tax_wl), Host.hostFmtWL(Host.st.stats.volume_wl), Host.st.stats.refunds))
  elseif cmd == "/btkset" then
    Host.hostSetPendingPos("btk")
  elseif cmd == "/pos1" or cmd == "/pos 1" then
    Host.hostSavePosFromSelf(1)
  elseif cmd == "/pos2" or cmd == "/pos 2" then
    Host.hostSavePosFromSelf(2)
  elseif cmd == "/pos" or cmd == "/posisi" then
    log("`wPosisi player BJ: berdiri `2di atas display box`w player lalu ketik `2/pos1 `w(player 1) atau `2/pos2 `w(player 2)")
    log("`wTile yang kamu pijak = tile player (taruhan diambil & bayaran dijatuhkan di situ), di bawah kaki = display box")
    log("`wKoordinat manual: `2/pos1 <x> <y> `w= tile di atas display box player 1")
  elseif cmd == "/take" then
    Host.hostManualTake()
  elseif cmd == "/winreset" or cmd == "/resetpot" or cmd == "/potreset" then
    Host.hostManualReset()
  elseif cmd == "/win1" or cmd == "/win 1" then
    Host.hostManualWin(1)
  elseif cmd == "/win2" or cmd == "/win 2" then
    Host.hostManualWin(2)
  elseif cmd == "/win" then
    log("`w/win1 = bayar pemenang player 1, /win2 = player 2 `w(pot dipotong tax /stax)")
    log("`w/take = ambil taruhan P1 & P2 (tile player + display box)   /stax <persen> = tax host")
    log("`w/winreset = buang pot yang belum dibayar (round batal / sudah dibayar manual)")
  elseif cmd == "/stax" then
    log("`4Usage: /stax <0-50>  contoh: /stax 5  (pot 10000 WL -> tax 500 WL, pemenang dibayar 9500 WL)")
  elseif cmd == "/starthost" or cmd == "/startsh" then
    Host.hostStarthost()
  elseif cmd == "/stophost" or cmd == "/stopsh" then
    Host.hostStophost()
  elseif cmd == "/cek" or cmd == "/gemcek" then
    -- v1.7.8: kalau tile /pos1 /pos2 sudah diset, tampil gems P1 vs P2 + siapa unggul
    if not Host.hostCekPos() then
      F.gemCheckNow(nil)
    end
  elseif cmd == "/autohost" then
    Host.setHostAuto(not cfg.host_auto)
  elseif cmd == "/hostad" then
    Host.setHostAds(not cfg.host_ad_enabled)
  elseif cmd == "/autospam" or cmd == "/spam" then
    setSpam(not cfg.spam_enabled)
  elseif cmd == "/startspam" then
    setSpam(true)
  elseif cmd == "/stopspam" then
    setSpam(false)
  elseif cmd == "/dropchat" or cmd == "/dc" then
    cfg.drop_chat_public = not cfg.drop_chat_public
    cfg.drop_chat = cfg.drop_chat_public
    if not cfg.drop_chat_public and threads["dropchat"] then
      dropPending = {}
    end
    log("`wDrop Chat: " .. stateText(cfg.drop_chat_public) .. " `w(layar sendiri: " .. stateText(cfg.drop_chat) .. ")")
  elseif cmd == "/pvb" then
    setVendBuy(not cfg.vend_buy)
  elseif cmd == "/pvbchat" then
    cfg.vend_chat = not cfg.vend_chat
    log("`wChat pembelian vend: " .. stateText(cfg.vend_chat) .. " `w(\"Berhasil Membeli <item> <jumlah>\", semua player lihat)")
    overlay("`wChat pembelian vend: " .. stateText(cfg.vend_chat))
  elseif cmd == "/takechat" or cmd == "/tc" then
    cfg.take_chat = not cfg.take_chat
    log("`wTake Chat lock (manual / auto collect): " .. stateText(cfg.take_chat) .. " `w(ambil lock sendiri = \"Collected\", semua player lihat)")
  elseif cmd == "/pullchat" or cmd == "/plc" then
    cfg.pull_chat = not cfg.pull_chat
    if not cfg.pull_chat then
      pullPending = {}
    end
    log("`wPull Chat: " .. stateText(cfg.pull_chat) .. " `w(pesan saat pull: " .. pullChatRender("?") .. "`w)")
  elseif cmd == "/pullchattext" then
    log("`wTeks pull chat sekarang: `2" .. tostring(cfg.pull_chat_text))
    log("`wUsage: /pullchattext <teks>  `8(placeholder: <me> = nama kamu GetUserName, <name> = nama player yang di-pull)")
  elseif cmd == "/wd" or cmd == "/dd" or cmd == "/bd" or cmd == "/bb" then
    dropMsg("`4Usage: " .. cmd .. " <jumlah>")
  elseif cmd == "/wp" then
    setWrench("pull")
  elseif cmd == "/wk" then
    setWrench("kick")
  elseif cmd == "/wb" then
    setWrench("worldban")
  elseif cmd == "/autopull" then
    cfg.auto_pull = not cfg.auto_pull
    log("`wAuto Pull: " .. stateText(cfg.auto_pull))
  elseif cmd == "/pullall" then
    RunThread(pullAll)
  elseif cmd == "/res" or cmd == "/respawn" then
    respawn()
  elseif cmd == "/lewa" then
    toggleSpinMode("lewa")
  elseif cmd == "/sleme" or cmd == "/lemesuper" then
    toggleSpinMode("sleme")
  elseif cmd == "/ceme" then
    toggleSpinMode("ceme")
  elseif cmd == "/hol" then
    toggleSpinMode("hol")
  elseif cmd == "/holr" then
    X.hol = {}
    log("`wHitungan HOL direset")
    overlay("`wHOL direset")
  elseif cmd == "/allmode" or cmd == "/all" then
    toggleSpinMode("all")
  elseif cmd == "/sspin" then
    cfg.short_spin = not cfg.short_spin
    log("`wShort Spin: " .. stateText(cfg.short_spin))
  elseif cmd == "/achamp" or cmd == "/acmp" or cmd == "/autochamp" then
    cfg.auto_champ = not cfg.auto_champ
    log("`wAuto Champ: " .. stateText(cfg.auto_champ))
    overlay("`wAuto Champ: " .. stateText(cfg.auto_champ))
  elseif cmd == "/cmp" or cmd == "/champ" then
    F.useChampagne()
  elseif cmd == "/tp" then
    cfg.tp_click = not cfg.tp_click
    log("`wClick-to-Teleport: " .. stateText(cfg.tp_click) .. " `w(" .. (cfg.tp_click_all and "semua tile" or "hanya display box") .. ")")
    overlay("`wClick-to-Teleport: " .. stateText(cfg.tp_click))
  elseif cmd == "/tpset" then
    cfg.tab = "Cheat"
    openUI()
  elseif cmd == "/gemdetect" then
    cfg.gemdetect = not cfg.gemdetect
    log("`wGem Detector: " .. stateText(cfg.gemdetect))
    overlay("`wGem Detector: " .. stateText(cfg.gemdetect))
  elseif cmd == "/pcek" or cmd == "/punchcek" then
    cfg.punch_gemcek = not cfg.punch_gemcek
    log("`wPunch Cek Gems: " .. stateText(cfg.punch_gemcek) .. " `w(pukul tile = umumkan gems yang drop di tile itu, semua player lihat)")
    overlay("`wPunch Cek Gems: " .. stateText(cfg.punch_gemcek))
  elseif cmd == "/autogems" or cmd == "/gemauto" or cmd == "/acek" then
    cfg.gem_auto = not cfg.gem_auto
    F.refreshExtraThreads()
    log("`wAuto Cek Gems: " .. stateText(cfg.gem_auto) .. " `w(gems hasil break diumumkan otomatis)")
    overlay("`wAuto Cek Gems: " .. stateText(cfg.gem_auto))
  elseif cmd == "/gemchat" then
    cfg.gem_auto_chat = not cfg.gem_auto_chat
    log("`wUmum gems di chat: " .. stateText(cfg.gem_auto_chat))
  elseif cmd == "/gemmode" then
    cfg.gem_auto_mode = cfg.gem_auto_mode == "tinggi" and "rendah" or "tinggi"
    log("`wMode gems: " .. (cfg.gem_auto_mode == "tinggi" and "`2tinggi (terbanyak menang)" or "`4rendah (terkecil menang)"))
  elseif cmd == "/gemmaks" or cmd == "/gemarea" then
    log("`4Usage: /gemmaks <angka>   /gemarea <lebar> <tinggi>  (contoh: /gemmaks 21  /gemarea 8 5)")
  elseif cmd == "/menu" or cmd == "/bothaxmenu" then
    menuDialog("hub")   -- v1.7.14: /menu selalu mulai dari portal utama
  elseif cmd == "/tag" then
    cfg.chat_tag = not cfg.chat_tag
    log("`wTag chat: " .. stateText(cfg.chat_tag) .. " `w(tag BotHax di depan chat biasa)")
  elseif cmd == "/wr" then
    cfg.wrench_cek = not cfg.wrench_cek
    log("`wWrench Cek: " .. stateText(cfg.wrench_cek) .. " `w(wrench blok = cek gems, tile kosong = convert DL)")
    overlay("`wWrench Cek: " .. stateText(cfg.wrench_cek))
  elseif cmd == "/idchand" then
    X.idchandArmed = true
    log("`ePasang 1 chandelier sekarang, ID item-nya disimpan untuk Host Casino.")
    overlay("`e[Chand] pasang 1 chand sekarang")
  elseif cmd == "/convert" or cmd == "/cvdl" or cmd == "/cdlb" then
    F.convertDLtoBGL()
  elseif cmd == "/gems" or cmd == "/takegems" then
    F.gemTakeAll()
  elseif cmd == "/gembaris" then
    cfg.gem_row_only = not cfg.gem_row_only
    log("`wCek per baris: " .. stateText(cfg.gem_row_only) .. " `w(wrench hanya hitung baris yang di-tap)")
  elseif cmd == "/teleid" then
    log("`4Usage: /teleid <id>  (contoh: /teleid 53785)")
  elseif cmd == "/pe" or cmd == "/punch" then
    log("`wPunch Effect: " .. (cfg.punch_effect > 0 and ("ID #" .. cfg.punch_effect) or "`4OFF"))
    log("`wUsage: /pe <0-255 | nama>  contoh: /pe rayman  /pe shotgun  /pe off")
  elseif cmd == "/setskin" then
    log("`4Usage: /setskin <r> <g> <b> [alpha]  contoh: /setskin 255 0 0")
  elseif cmd == "/blinkskin" or cmd == "/blskin" then
    F.setBlinkSkin(not cfg.blink_skin)
  elseif cmd == "/antilag" or cmd == "/alag" then
    F.setAntiLag(not cfg.anti_lag)
  elseif cmd == "/slave" or cmd == "/antislave" then
    F.setAntiSlave(not cfg.anti_slave)
  elseif cmd == "/titles" or cmd == "/ranktitles" then
    cfg.rank_titles = not cfg.rank_titles
    F.refreshNames()
    log("`wRank Title: " .. stateText(cfg.rank_titles))
  elseif cmd == "/spintitle" then
    cfg.spin_titles = not cfg.spin_titles
    if not cfg.spin_titles then
      X.spin = {}
    end
    F.refreshNames()
    log("`wSpin Title: " .. stateText(cfg.spin_titles))
  elseif cmd == "/pingtag" or cmd == "/showping" then
    cfg.ping_tag = not cfg.ping_tag
    F.refreshNames()
    F.refreshExtraThreads()
    log("`wPing Tag: " .. stateText(cfg.ping_tag))
  elseif cmd == "/bsdb" then
    cfg.block_sdb = not cfg.block_sdb
    log("`wBlock SDB: " .. stateText(cfg.block_sdb))
  elseif cmd == "/smodal" or cmd == "/showbal" or cmd == "/showmodal" then
    cfg.show_bal = not cfg.show_bal
    log("`wShow Modal: " .. stateText(cfg.show_bal))
  elseif cmd == "/blue" then
    F.convertBlackToBlue()
  elseif cmd == "/black" then
    F.convertBlueToBlack()
  elseif cmd == "/cbgl" then
    F.setTelephone("conv", not cfg.tele_convert)
  elseif cmd == "/buydl" or cmd == "/cdl" then
    F.setTelephone("dl", not cfg.tele_buy_dl)
  elseif cmd == "/buybgl" then
    F.setTelephone("bgl", not cfg.tele_buy_bgl)
  elseif cmd == "/bank" then
    pcall(SendPacket, 2, "action|dialog_return\ndialog_name|popup\nbuttonClicked|bgls\n")
  elseif cmd == "/dp" or cmd == "/depo" or cmd == "/deposit" then
    F.bankDeposit(0)
  elseif cmd == "/wt" or cmd == "/withdraw" then
    dropMsg("`4Usage: /wt <jumlah BGL>  (contoh /wt 50)")
  elseif cmd == "/modal" or cmd == "/bal" or cmd == "/mybal" or cmd == "/balance" then
    F.showModal()
  elseif cmd == "/cdrop" or cmd == "/clickdrop" then
    cfg.click_drop = not cfg.click_drop
    if cfg.click_drop then
      cfg.click_trash = false
    end
    F.refreshExtraThreads()
    log("`wClick Drop: " .. stateText(cfg.click_drop) .. " `w(klik item di inventory = drop)")
    overlay("`wClick Drop: " .. stateText(cfg.click_drop))
  elseif cmd == "/ft" or cmd == "/fasttrash" then
    cfg.click_trash = not cfg.click_trash
    if cfg.click_trash then
      cfg.click_drop = false
    end
    F.refreshExtraThreads()
    log("`wClick Trash: " .. stateText(cfg.click_trash) .. " `w(klik item di inventory = trash)")
    overlay("`wClick Trash: " .. stateText(cfg.click_trash))
  elseif cmd == "/wrp" then
    setWrench("pull")
  elseif cmd == "/wrk" then
    setWrench("kick")
  elseif cmd == "/wrb" or cmd == "/wrt" then
    setWrench("worldban")
  elseif cmd == "/cp" or cmd == "/cpull" then
    cfg.touch_pull, cfg.touch_kick = not cfg.touch_pull, false
    log("`wTouch Pull: " .. stateText(cfg.touch_pull))
  elseif cmd == "/repull" or cmd == "/rp" then
    F.repullLast()
  elseif cmd == "/calcu" or cmd == "/calc" then
    log("`4Usage: /calcu <a><op><b>  contoh: /calcu 28x28   /calcu 12.5+5")
  elseif cmd == "/hotkey" or cmd == "/hk" then
    cfg.tab = "Tools"
    openUI()
  elseif cmd == "/magscan" or cmd == "/mscan" or cmd == "/mags" then
    F.magScanStart()
  elseif cmd == "/fps" then
    log("`wFPS limit: " .. (tonumber(cfg.fps_limit) == 0 and "tidak diubah" or tostring(cfg.fps_limit)) .. "  | FPS HUD: " .. stateText(cfg.fps_hud))
    log("`wUsage: /fps <angka>   /fps hud")
  elseif cmd == "/myfps" or cmd == "/ping" then
    F.showPing()
  elseif cmd == "/rl" or cmd == "/re" or cmd == "/relog" then
    F.relog()
  elseif cmd == "/ui" then
    if cfg.ui_open then
      cfg.ui_open = false
    else
      openUI()
    end
  else
    return false
  end
  return true
end

-- ================= CONFIG FILE =================
local function saveConfig()
  local ok, result = pcall(function()
    local f = io.open(CFG_FILE, "w")
    if not f then
      return false
    end
    for _, k in ipairs(CFG_KEYS) do
      local v = cfg[k]
      if k == "anti_pickup" and Host.st.prevAP ~= nil then
        v = Host.st.prevAP
      end
      if k == "spam_slots" then
        f:write(k, "=", spamEncodeSlots(), "\n")
      elseif k == "hotkeys" then
        f:write(k, "=", F.hotkeyEncode(), "\n")
      elseif k == "btk_pos" then
        f:write(k, "=", Host.hostEncodePos(), "\n")
      elseif k == "host_stats" then
        f:write(k, "=", table.concat({Host.st.stats.games, Host.st.stats.tax_wl, Host.st.stats.volume_wl, Host.st.stats.refunds}, ","), "\n")
      elseif type(v) == "string" then
        f:write(k, "=", v:gsub("[%c]", " "), "\n")
      elseif v ~= nil then
        f:write(k, "=", tostring(v), "\n")
      end
    end
    f:close()
    return true
  end)
  if ok and result then
    log("`2Config tersimpan: " .. CFG_FILE)
    overlay("`2[FREE SCRIPT] Config saved")
  else
    log("`4Gagal simpan config: " .. tostring(result))
  end
end

local function loadConfig()
  local ok, err = pcall(function()
    local f = io.open(CFG_FILE, "r")
    if not f then
      return "none"
    end
    local data = f:read("*a") or ""
    f:close()
    local legacyPos = nil
    for line in data:gmatch("[^\r\n]+") do
      local k, v = line:match("^([%w_]+)=([^\r\n]*)$")
      if k and k == "spam_slots" then
        cfg.spam_slots = spamDecodeSlots(v)
      elseif k and k == "hotkeys" then
        cfg.hotkeys = F.hotkeyDecode(v)
      elseif k and k == "btk_pos" then
        Host.hostDecodePos(v)
      elseif k and k == "host_stats" then
        local g, tw, vw, rf = v:match("^(%d+),(%d+),(%d+),(%d+)$")
        if g then
          Host.st.stats.games, Host.st.stats.tax_wl, Host.st.stats.volume_wl, Host.st.stats.refunds = tonumber(g), tonumber(tw), tonumber(vw), tonumber(rf)
        end
      elseif k and k == "bj_pos" then
        legacyPos = v
      elseif k and cfg[k] ~= nil and k ~= "ui_open" and k ~= "tab" then
        local current = cfg[k]
        if type(current) == "boolean" then
          cfg[k] = v == "true"
        elseif type(current) == "number" then
          cfg[k] = tonumber(v) or current
        else
          cfg[k] = v
        end
      end
    end
    -- config lama (v1.5): bj_pos -> btk_pos
    if legacyPos then
      Host.hostDecodeLegacyPos(legacyPos)
    end
    -- config lama: spam_text/spam_delay (satu pesan) -> slot pertama
    if #cfg.spam_slots == 0 and data:find("spam_text=", 1, true) then
      local oldText = data:match("spam_text=([^\r\n]*)") or ""
      local oldDelay = tonumber(data:match("spam_delay=(%d+)")) or 3000
      if oldText ~= "" then
        cfg.spam_slots[1] = {active = true, text = oldText, delay = oldDelay}
      end
    end
    -- config lama: reme=true  ->  spin_mode=reme
    if data:find("reme=true", 1, true) and cfg.spin_mode == "" then
      cfg.spin_mode = "reme"
    end
    if cfg.spin_mode ~= "" and not GAMES[cfg.spin_mode] then
      cfg.spin_mode = ""
    end
  end)
  if ok and err == "none" then
    log("`8Config belum ada, pakai pengaturan bawaan")
  elseif ok then
    log("`2Config dimuat")
  else
    log("`8Config belum ada / gagal baca: " .. tostring(err))
  end
end

-- ================= HOOKS =================
-- ================= SOCIAL PORTAL / MENU DIALOG (v1.7.14) =================
-- Desain hub: portal utama hanya berisi status ringkas + 6 seksi berikon.
-- Tiap seksi punya layar sendiri (menuView), jadi tidak lagi satu layar penuh
-- 40 tombol. Klik tombol apa pun = layar yang sama di-refresh dengan status
-- terbaru (tetap satu layar, bukan popup lain).
-- Semua layar & helper portal dibungkus SATU IIFE: scope-nya terpisah dari chunk
-- utama, jadi tidak menambah local variable level chunk (script ini sudah dekat
-- batas 200 local per function Lua - menambah local di level chunk bikin error
-- "too many local variables"). Dari luar hanya ada portalDialog + menuClick;
-- menuDialog (deklarasi di atas) diisi dari dalam IIFE. Buka dari layar utama
-- dilakukan lewat argumen: menuDialog("hub") / portalDialog("hub") - tanpa
-- argumen = refresh layar yang sedang terbuka.

local portalDialog, menuClick   -- diisi IIFE di bawah

portalDialog, menuClick = (function()
  local menuView = "hub"   -- hub / hostman / casino / cheat / player / gems / misc

-- tombol datar: label putih + status ON/OFF (on = nil -> tombol aksi biasa)
local function dlgBtn(id, label, on)
  local state = ""
  if on ~= nil then
    state = on and " `2ON" or " `4OFF"
  end
  return "add_button|bh_" .. id .. "|`0" .. label .. state .. "``|noflags|0|0|"
end

-- tombol besar berikon (add_button_with_icon), frame biru = seksi/aksi utama,
-- frame kuning = aksi uang (TAKE / WIN)
local function dlgBtnIcon(id, label, frame, icon)
  return "add_button_with_icon|bh_" .. id .. "|`0" .. label .. "``|" .. frame .. "|" .. icon .. "||"
end

-- judul layar: teks besar + ikon item di kirinya
local function dlgHead(title, icon)
  return "add_label_with_icon|big|" .. title .. "|left|" .. icon .. "|"
end

-- baris keterangan kecil (abu-abu, tidak mencolok)
local function dlgNote(text)
  return "add_textbox|`8" .. text .. "``|left|"
end

-- baris status kecil di layar
local function dlgSmall(text)
  return "add_smalltext|" .. text .. "|left|"
end

-- tombol kembali ke portal utama (ada di tiap layar seksi)
local function dlgBack()
  return "add_button|bh_back|`9Kembali ke Portal``|noflags|0|0|"
end

-- ---- layar portal utama: status ringkas + seksi berikon ----
local function viewHub()
  local m = Host.st.manual
  local rows = {
    dlgHead("`wFREE SCRIPT `9Portal``", 242),
    "add_spacer|small|",
    dlgSmall("`9v" .. VERSION .. "  `8-  `9World: `w" .. currentWorld() .. "``  `8-  `9Tax host: `w" .. tostring(cfg.bj_tax) .. "%``"),
  }
  if Host.st.sh.running then
    rows[#rows + 1] = dlgSmall("`9Host 3 ronde: `2BERJALAN``")
  end
  if m.taken and m.pot > 0 then
    local _, pay = Host.hostTaxOf(m.pot)
    rows[#rows + 1] = dlgSmall("`9Pot pending `1" .. Host.hostFmtWL(m.pot) .. "`9, pemenang dibayar `2" ..
      Host.hostFmtWL(pay) .. "`9 - buka seksi `wHost Manual`9")
  end
  rows[#rows + 1] = "add_spacer|small|"
  rows[#rows + 1] = dlgBtnIcon("goto_hostman", "Host Manual", "staticBlueFrame", 1796)
  rows[#rows + 1] = dlgBtnIcon("goto_casino", "Host Casino", "staticBlueFrame", 758)
  rows[#rows + 1] = dlgBtnIcon("goto_cheat", "Cheat & Visual", "staticBlueFrame", 2)
  rows[#rows + 1] = dlgBtnIcon("goto_player", "Player Tools", "staticBlueFrame", 32)
  rows[#rows + 1] = dlgBtnIcon("goto_gems", "Gems & Convert", "staticBlueFrame", 112)
  rows[#rows + 1] = dlgBtnIcon("goto_misc", "Lainnya", "staticBlueFrame", 3898)
  rows[#rows + 1] = "add_spacer|small|"
  rows[#rows + 1] = dlgNote("Host Manual: posisi player, TAKE taruhan, bayar pemenang, tax")
  return table.concat(rows, "\n")
end

-- ---- layar HOST MANUAL (v1.7.14): satu menu untuk host manual penuh ----
-- Status box P1/P2 + pot + tax selalu terlihat, jadi host tahu langkah berikutnya
-- tanpa harus /cek /pos lewat chat. Input tax (0-50) bisa langsung disimpan.
local function viewHostman()
  local m = Host.st.manual
  local p1, p2 = Host.hostPos("p1box"), Host.hostPos("p2box")
  local function posTxt(p)
    if p then
      return "`2(" .. tostring(p.x) .. ", " .. tostring(p.y) .. ")``"
    end
    return "`4belum diset``"
  end
  local potTxt
  if m.busy then
    potTxt = "`eTAKE / pembayaran sedang berjalan...``"
  elseif m.taken and m.pot > 0 then
    local taxWl, pay = Host.hostTaxOf(m.pot)
    potTxt = "`9Pot `1" .. Host.hostFmtWL(m.pot) .. "`9 = P1 `2" .. Host.hostFmtWL(m.bet1) ..
      "`9 + P2 `2" .. Host.hostFmtWL(m.bet2) .. "`9, tax " .. tostring(cfg.bj_tax) .. "% = " .. Host.hostFmtWL(taxWl) ..
      "`9, pemenang dibayar `2" .. Host.hostFmtWL(pay) .. "``"
  else
    potTxt = "`8Belum ada taruhan di tangan - klik TAKE setelah kedua player drop``"
  end
  return table.concat({
    dlgHead("`wHost `9Manual``", 1796),
    dlgNote("Posisi player, taruhan & bayar pemenang"),
    "add_spacer|small|",
    dlgSmall("`9Box P1``: " .. posTxt(p1)),
    dlgSmall("`9Box P2``: " .. posTxt(p2)),
    dlgSmall("`9Tax host``: `w" .. tostring(cfg.bj_tax) .. "%``"),
    dlgSmall(potTxt),
    "add_spacer|small|",
    dlgBtnIcon("pos1", "Set Posisi P1 `9- berdiri di display box", "staticBlueFrame", 1422),
    dlgBtnIcon("pos2", "Set Posisi P2 `9- berdiri di display box", "staticBlueFrame", 1422),
    dlgBtnIcon("take", "TAKE Taruhan `9(/take)", "staticYellowFrame", 242),
    dlgBtnIcon("win1", "WIN P1 `9(/win1)", "staticYellowFrame", 1796),
    dlgBtnIcon("win2", "WIN P2 `9(/win2)", "staticYellowFrame", 1796),
    "add_spacer|small|",
    dlgBtn("winreset", "Reset Pot (/winreset)"),
    dlgBtn("cek", "Cek Gems P1 vs P2 (/cek)"),
    "add_spacer|small|",
    dlgSmall("`9Tax host `8(0-50%):``"),
    "add_text_input|tax_in||" .. tostring(cfg.bj_tax) .. "|2|",
    dlgBtnIcon("stax", "Simpan Tax `9(/stax)", "staticBlueFrame", 242),
    "add_spacer|small|",
    dlgBack(),
  }, "\n")
end

-- ---- layar HOST CASINO: auto host 3 ronde + bot game BTK/BJ ----
local function viewCasino()
  local shTxt
  if Host.st.sh.running then
    shTxt = "`9Host 3 ronde: `2BERJALAN`` `9- klik Stop Host (taruhan game aktif dikembalikan)"
  else
    shTxt = "`9Host 3 ronde: `8tidak berjalan`` `9- butuh posisi /pos1 /pos2"
  end
  return table.concat({
    dlgHead("`wHost `9Casino``", 758),
    dlgNote("Auto host 3 ronde & bot game BTK / BJ"),
    "add_spacer|small|",
    dlgSmall(shTxt),
    "add_spacer|small|",
    dlgBtnIcon("shstart", "Start Host `9- tunggu taruhan, 3 ronde chand, maks 21", "staticBlueFrame", 2),
    dlgBtn("shstop", "Stop Host (/stophost)"),
    "add_spacer|small|",
    dlgSmall("`9Bot game: tunggu taruhan P1 & P2 sama besar -> ambil -> main -> bayar``"),
    dlgBtnIcon("btk", "Mulai BTK", "staticBlueFrame", 758),
    dlgBtnIcon("bj", "Mulai BJ", "staticBlueFrame", 758),
    dlgBtn("autohost", "Auto Host", cfg.host_auto),
    dlgBtn("setup", "Setup Tile BTK (/btkset)"),
    dlgBtn("check", "Cek Gems BTK"),
    dlgBtn("stop", "Batalkan Game (klik 2x)"),
    "add_spacer|small|",
    dlgBack(),
  }, "\n")
end

-- ---- layar CHEAT & VISUAL ----
local function viewCheat()
  return table.concat({
    dlgHead("`wCheat `9& Visual``", 2),
    dlgNote("Modfly, ghost, skins, collect & spam"),
    "add_spacer|small|",
    dlgBtn("modfly", "ModFly (noclip)", cfg.modfly),
    dlgBtn("ghost", "Ghost Mode", cfg.ghost),
    dlgBtn("collect", "Auto Collect", cfg.auto_collect),
    dlgBtn("punchcollect", "Punch Collect (/pc)", cfg.punch_collect),
    dlgBtn("antipickup", "Anti Pickup", cfg.anti_pickup),
    dlgBtn("rainbow", "Rainbow Skin", cfg.rainbow_skin),
    dlgBtn("blink", "Blink Skin", cfg.blink_skin),
    dlgBtn("spam", "Auto Spam", cfg.spam_enabled),
    "add_spacer|small|",
    dlgBack(),
  }, "\n")
end

-- ---- layar PLAYER TOOLS ----
local function viewPlayer()
  return table.concat({
    dlgHead("`wPlayer `9Tools``", 32),
    dlgNote("Pull, wrench & vend"),
    "add_spacer|small|",
    dlgBtn("autopull", "Auto Pull (player masuk)", cfg.auto_pull),
    dlgBtn("pullchat", "Pull Chat", cfg.pull_chat),
    dlgBtn("pullall", "Pull All"),
    dlgBtn("repull", "Re-pull Terakhir (/repull)"),
    "add_spacer|small|",
    dlgBtn("wpull", "Wrench Pull", cfg.wrench_mode == "pull"),
    dlgBtn("wkick", "Wrench Kick", cfg.wrench_mode == "kick"),
    dlgBtn("wban", "Wrench World Ban", cfg.wrench_mode == "worldban"),
    "add_spacer|small|",
    dlgBtn("pvb", "Punch Vend to Buy", cfg.vend_buy),
    dlgBtn("pvbchat", "Chat Pembelian Vend", cfg.vend_chat),
    "add_spacer|small|",
    dlgBack(),
  }, "\n")
end

-- ---- layar GEMS & CONVERT ----
local function viewGems()
  return table.concat({
    dlgHead("`wGems `9& Convert``", 112),
    dlgNote("Cek, ambil & convert otomatis"),
    "add_spacer|small|",
    dlgBtn("autogems", "Auto Cek Gems", cfg.gem_auto),
    dlgBtn("gemd", "Gem Detector", cfg.gemdetect),
    dlgBtn("pcek", "Punch Cek Gems (/pcek)", cfg.punch_gemcek),
    dlgBtn("cek", "Cek Gems Sekarang (/cek)"),
    "add_spacer|small|",
    dlgBtnIcon("takegems", "Ambil Semua Gems (/gems)", "staticBlueFrame", 112),
    dlgBtnIcon("convert", "Convert DL ke BGL (/convert)", "staticBlueFrame", 3898),
    "add_spacer|small|",
    dlgBack(),
  }, "\n")
end

-- ---- layar LAINNYA ----
local function viewMisc()
  return table.concat({
    dlgHead("`wLainnya``", 3898),
    dlgNote("Tools & tampilan"),
    "add_spacer|small|",
    dlgBtn("sdb", "Block SDB", cfg.block_sdb),
    dlgBtn("alag", "Anti Lag", cfg.anti_lag),
    dlgBtn("slave", "Anti Slave", cfg.anti_slave),
    dlgBtn("fpshud", "FPS HUD", cfg.fps_hud),
    "add_spacer|small|",
    dlgBtn("ui", "Buka Jendela UI (INSERT / /ui)"),
    "add_spacer|small|",
    dlgBack(),
  }, "\n")
end

local VIEWS = {
  hub = viewHub, hostman = viewHostman, casino = viewCasino, cheat = viewCheat,
  player = viewPlayer, gems = viewGems, misc = viewMisc,
}

local function viewBody()
  return (VIEWS[menuView] or viewHub)()
end

menuDialog = function(view)
  if view then menuView = view end
  local dialog = table.concat({
    "set_default_color|`o",
    viewBody(),
    "add_quick_exit|",
    "end_dialog|bothax_menu|Tutup||",
  }, "\n") .. "\n"
  pcall(SendVariantList, {[0] = "OnDialogRequest", [1] = dialog}, -1)
end

-- v1.7.9: UI pengganti Social Portal. Hook OnVariant memblokir dialog Social Portal
-- asli (guild member, friend list, dsb.) dan mengirim dialog ini sebagai gantinya.
-- Setelah tombol portal diklik, menuClick merefresh dialog ini (bukan popup lain);
-- v1.7.14: yang direfresh adalah layar seksi yang sedang terbuka (menuView).
local function renderPortal(view)
  if view then menuView = view end
  local dialog = table.concat({
    "set_default_color|`o",
    viewBody(),
    "add_quick_exit|",
    "end_dialog|bothax_portal|Tutup||",
  }, "\n") .. "\n"
  pcall(SendVariantList, {[0] = "OnDialogRequest", [1] = dialog}, -1)
end

-- id = tombol yang diklik (tanpa awalan bh_), surface = dialog asal klik
-- (bothax_menu / bothax_portal / socialportal) supaya refresh tampil di layar yang sama.
-- packet = isi paket dialog_return (dipakai membaca input tax dari layar Host Manual).
-- v1.7.14: goto_* = pindah layar seksi, back = kembali ke portal utama.
local function click(id, surface, packet)
  if id == "back" then
    menuView = "hub"
  elseif id == "goto_hostman" then
    menuView = "hostman"
  elseif id == "goto_casino" then
    menuView = "casino"
  elseif id == "goto_cheat" then
    menuView = "cheat"
  elseif id == "goto_player" then
    menuView = "player"
  elseif id == "goto_gems" then
    menuView = "gems"
  elseif id == "goto_misc" then
    menuView = "misc"
  elseif id == "stax" then
    -- baca add_text_input "tax_in" dari layar Host Manual, lalu simpan
    local tax = packet and packet:match("tax_in|([^|\n]*)")
    tax = tax and tonumber((tax:gsub("%s", "")))
    if tax then
      Host.setHostTax(tax)
    else
      log("`4[Host] Tax kosong / bukan angka - ketik 0-50 (contoh /stax 5)")
      overlay("`4[Host] Tax kosong / bukan angka (0-50)")
    end
  elseif id == "spam" then
    setSpam(not cfg.spam_enabled)
  elseif id == "modfly" then
    setModfly(not cfg.modfly)
  elseif id == "ghost" then
    toggleGhost()
  elseif id == "blink" then
    F.setBlinkSkin(not cfg.blink_skin)
  elseif id == "collect" then
    cfg.auto_collect = not cfg.auto_collect
    refreshThreads()
  elseif id == "punchcollect" then
    cfg.punch_collect = not cfg.punch_collect
    log("`wPunch Collect: " .. stateText(cfg.punch_collect))
  elseif id == "antipickup" then
    cfg.anti_pickup = not cfg.anti_pickup
  elseif id == "rainbow" then
    cfg.rainbow_skin = not cfg.rainbow_skin
    if cfg.rainbow_skin then
      cfg.blink_skin = false
    end
    refreshThreads()
  elseif id == "autopull" then
    cfg.auto_pull = not cfg.auto_pull
    log("`wAuto Pull: " .. stateText(cfg.auto_pull))
  elseif id == "pullchat" then
    cfg.pull_chat = not cfg.pull_chat
    if not cfg.pull_chat then
      pullPending = {}
    end
    log("`wPull Chat: " .. stateText(cfg.pull_chat))
  elseif id == "pullall" then
    RunThread(pullAll)
  elseif id == "repull" then
    F.repullLast()
  elseif id == "wpull" then
    setWrench("pull")
  elseif id == "wkick" then
    setWrench("kick")
  elseif id == "wban" then
    setWrench("worldban")
  elseif id == "pvb" then
    setVendBuy(not cfg.vend_buy)
  elseif id == "pvbchat" then
    cfg.vend_chat = not cfg.vend_chat
    log("`wChat pembelian vend: " .. stateText(cfg.vend_chat))
    overlay("`wChat pembelian vend: " .. stateText(cfg.vend_chat))
  elseif id == "pos1" then
    Host.hostSavePosFromSelf(1)
  elseif id == "pos2" then
    Host.hostSavePosFromSelf(2)
  elseif id == "btk" then
    Host.hostStart("BTK")
  elseif id == "bj" then
    Host.hostStart("BJ")
  elseif id == "autohost" then
    Host.setHostAuto(not cfg.host_auto)
  elseif id == "setup" then
    Host.hostSetPendingPos("btk")
  elseif id == "take" then
    Host.hostManualTake()
  elseif id == "win1" then
    Host.hostManualWin(1)
  elseif id == "win2" then
    Host.hostManualWin(2)
  elseif id == "winreset" then
    Host.hostManualReset()
  elseif id == "shstart" then
    Host.hostStarthost()
  elseif id == "shstop" then
    Host.hostStophost()
  elseif id == "check" then
    Host.hostManualCheck()
  elseif id == "stop" then
    Host.hostManualEnd()
  elseif id == "autogems" then
    cfg.gem_auto = not cfg.gem_auto
    F.refreshExtraThreads()
    log("`wAuto Cek Gems: " .. stateText(cfg.gem_auto))
  elseif id == "cek" then
    if not Host.hostCekPos() then
      F.gemCheckNow(nil)
    end
  elseif id == "gemd" then
    cfg.gemdetect = not cfg.gemdetect
    log("`wGem Detector: " .. stateText(cfg.gemdetect))
  elseif id == "pcek" then
    cfg.punch_gemcek = not cfg.punch_gemcek
    log("`wPunch Cek Gems: " .. stateText(cfg.punch_gemcek))
    overlay("`wPunch Cek Gems: " .. stateText(cfg.punch_gemcek))
  elseif id == "takegems" then
    F.gemTakeAll()
  elseif id == "convert" then
    F.convertDLtoBGL()
  elseif id == "sdb" then
    cfg.block_sdb = not cfg.block_sdb
    log("`wBlock SDB: " .. stateText(cfg.block_sdb))
  elseif id == "alag" then
    F.setAntiLag(not cfg.anti_lag)
  elseif id == "slave" then
    F.setAntiSlave(not cfg.anti_slave)
  elseif id == "fpshud" then
    cfg.fps_hud = not cfg.fps_hud
    log("`wFPS HUD: " .. stateText(cfg.fps_hud))
  elseif id == "ui" then
    openUI()
    return
  end
  -- refresh layar yang sama dengan status terbaru (portal klik = refresh portal,
  -- menu klik = refresh menu, layar seksi yang sedang terbuka tetap sama) -
  -- bukan membuka popup lain. v1.7.14: berlaku untuk tombol aksi juga, jadi
  -- status pot / posisi / tax di layar Host Manual langsung terbarui.
  RunThread(function()
    Sleep(200)
    if surface == "socialportal" or surface == "bothax_portal" then
      portalDialog()
    else
      menuDialog()
    end
  end)
end

  return renderPortal, click
end)()

local function hookSendPacket(pktType, packet)
  if pktType ~= 2 or type(packet) ~= "string" then
    return false
  end
  if packet:find("dialog_name|bothax_welcome", 1, true) then
    return true
  end
  -- tombol BotHax, baik dari Social Portal maupun dari dialog menu
  local id = packet:match("buttonClicked|bh_(%w+)")   -- %w+: id boleh berangka (win1 / win2)
  if id then
    -- surface = dialog asal klik, supaya refresh tampil di layar yang sama
    -- packet ikut dikirim supaya menuClick bisa baca add_text_input (tax_in)
    menuClick(id, packet:match("dialog_name|([%w_]+)"), packet)
    return true
  end
  if packet:find("dialog_name|bothax_menu", 1, true) then
    return true
  end
  if packet:find("dialog_name|bothax_portal", 1, true) then
    return true   -- tombol Tutup portal / return lain jangan dikirim ke server
  end
  -- auto wrench: wrench player langsung pull / kick / ban
  if cfg.wrench_mode ~= "" then
    local target = tonumber(packet:match("action|wrench\n|netid|(%d+)"))
    if target then
      local me = localPlayer()
      if me and target ~= tonumber(me.netid) then
        wrenchAction(target, cfg.wrench_mode)
        return true
      end
    end
  end
  local text = packet:match("action|input\n|text|([^\n]*)")
  if not text then
    return false
  end
  if F.execChat(text) then
    return true
  end
  -- v1.7.3 (/tag): tambahkan tag BotHax di depan chat biasa.
  -- Pesan yang sudah diawali kode warna (chat bot) atau sudah bertag tidak diubah.
  if cfg.chat_tag and text ~= "" and text:sub(1, 1) ~= "`" and not text:find(TAG, 1, true) then
    say(TAG .. " " .. text)
    return true
  end
  return false
end

local function hookVariant(varlist, netid)
  if type(varlist) ~= "table" then
    return false
  end
  -- Punch Vend: sembunyikan dialog vend yang dibuka otomatis + catat nama itemnya (v1.7.13)
  if VEND.sembunyi and varlist[0] == "OnDialogRequest" and tostring(varlist[1]):find("vend") then
    vendRememberItem(tostring(varlist[1]))
    return true
  end
  if varlist[0] == "OnSpawn" then
    -- anti slave: spawn spammer slave diblok & disembunyikan (onSpawn mengembalikan true)
    if ui.onSpawn(tostring(varlist[1] or "")) == true then
      return true
    end
    return false
  end
  -- v1.7 Block SDB: sembunyikan broadcast SB
  if varlist[0] == "OnSDBroadcast" and cfg.block_sdb then
    return true
  end
  -- v1.7: sinkronkan saldo bank (dipakai /modal)
  if varlist[0] == "OnConsoleMessage" and type(varlist[1]) == "string" then
    local c = tostring(varlist[1]):gsub("`.", "")
    if c:find("BGLs in the Bank", 1, true) or c:find("Blue Gem Locks in the Bank", 1, true) then
      local b = c:match("You have (%d[%d,]*) BGLs in the Bank") or c:match("Blue Gem Locks in the Bank: *(%d[%d,]*)")
      if b then
        X.bank = tonumber((b:gsub(",", ""))) or X.bank
      end
    end
  end
  -- v1.7 Mag Scan: balasan dialog magplant (didahulukan sebelum handler remote Host)
  if varlist[0] == "OnDialogRequest" and F.magScanDialog(tostring(varlist[1] or "")) then
    return true
  end
  -- Reme: kasih label pada hasil spin roulette
  -- Host: dialog magplant (ambil remote) dan bubble remote
  if varlist[0] == "OnDialogRequest" and Host.st.waiting_remote then
    local dlg = tostring(varlist[1] or "")
    if dlg:find("magplant_edit", 1, true) or dlg:find("The machine is disabled.", 1, true) then
      if dlg:find("DISABLED", 1, true) or dlg:find("The machine is disabled.", 1, true) then
        Host.st.waiting_remote = false
        Host.st.mag_disabled_ack = true
        Host.st.remote_empty = true
        return true
      end
      local tm = Host.st.target_mag or {}
      local mx = tm.x or tonumber(dlg:match("x|(%d+)")) or 0
      local my = tm.y or tonumber(dlg:match("y|(%d+)")) or 0
      Host.st.waiting_remote = false
      Host.st.remote_sent = true
      pcall(SendPacket, 2, "action|dialog_return\ndialog_name|magplant_edit\nx|" .. mx .. "|\ny|" .. my .. "|\nbuttonClicked|getRemote\n")
      return true
    end
  end
  if varlist[0] == "OnTalkBubble" and (Host.st.taking_remote or Host.st.active) then
    local bubble = tostring(varlist[2] or "")
    if bubble:find("You received a MAGPLANT 5000 Remote", 1, true) then
      Host.st.got_remote_ack = true
      Host.st.remote_empty = false
      local w = currentWorld()
      if w ~= "-" then
        Host.st.last_remote_world = w:upper()
      end
      overlay("`2[Host] Magplant Remote didapat!")
    elseif bubble:find("The MAGPLANT 5000 is empty", 1, true) then
      Host.st.remote_empty = true
      overlay("`e[Host] Magplant kosong - coba magplant lain...")
    end
  end
  if varlist[0] == "OnTalkBubble" then
    Host.hostOnTalk(varlist[1], varlist[2])
  end
  if cfg.spin_mode ~= "" and not ui.relabel and (varlist[0] == "OnTalkBubble" or varlist[0] == "OnConsoleMessage") then
    local idx = varlist[0] == "OnTalkBubble" and 2 or 1
    local body = tostring(varlist[idx] or "")
    if body:find("spun the wheel", 1, true) or body:find("spun the roulette", 1, true) then
      local plain = body:gsub("`.", "")
      local num = tonumber(plain:match("and got (%d+)") or plain:match("(%d+)"))
      -- v1.7: simpan angka spin terakhir player (spin title) + kunci HITungan HOL per player
      local spinKey = "0"
      if varlist[0] == "OnTalkBubble" and tonumber(varlist[1]) then
        spinKey = tostring(varlist[1])
        F.recordSpin(tonumber(varlist[1]), num)
      end
      if cfg.spin_mode == "hol" and varlist[0] == "OnConsoleMessage" then
        return false   -- HOL dihitung dari bubble (per player) saja, agar tidak dobel
      end
      local label = gameLabel(num, spinKey)
      if label ~= "" then
        local tag = (body:find("<", 1, true) and body:find(">", 1, true)) and "`0[`4FAKE`0] " or "`0[`2REAL`0] "
        -- v1.7 Short Spin: tampilkan angka + hasil saja
        local shown = tag .. body .. " " .. label
        if cfg.short_spin then
          shown = tag .. "`9" .. tostring(num) .. " " .. label
        end
        if varlist[0] == "OnTalkBubble" then
          varlist[idx] = shown
          ui.relabel = true
          pcall(SendVariantList, varlist, netid or -1)
          ui.relabel = false
          return true   -- blok bubble asli, kirim versi berlabel
        else
          ui.relabel = true
          pcall(LogToConsole, shown)
          ui.relabel = false
          return true
        end
      end
    end
  end
  if varlist[0] ~= "OnDialogRequest" then
    return false
  end
  local dlg = tostring(varlist[1] or "")
  -- v1.7 Mag Scan: balasan dialog magplant saat scan berjalan
  if F.magScanDialog(dlg) then
    return true
  end
  -- v1.7 Telephone: wrench telephone langsung beli DL / BGL atau convert DL -> BGL
  if cfg.tele_buy_dl or cfg.tele_buy_bgl or cfg.tele_convert then
    if dlg:find("fast delivery", 1, true) then
      return true   -- lewati dialog konfirmasi
    end
    if F.telephoneDialog(dlg) then
      return true
    end
  end
  -- v1.7 Show Modal: dialog inventory player dibuka -> hitung modal, tampilkan sebagai overlay
  if cfg.show_bal and dlg:find("'s Inventory", 1, true) then
    local info = F.parseInventory(dlg)
    if info then
      local msg = "`w" .. info.name .. ": " .. F.fmtMod(info.total) .. " `w(" .. info.champ .. " Champ)"
      log(msg)
      overlay(msg)
    end
    return true
  end
  -- v1.7 Show Modal: popup wrench player -> buka inventory-nya
  if cfg.show_bal and dlg:find("embed_data|netID|", 1, true) and dlg:find("popup", 1, true) then
    local target = dlg:match("embed_data|netID|(%d+)")
    local me = localPlayer()
    if target and not (me and tonumber(me.netid) == tonumber(target)) then
      pcall(SendPacket, 2, "action|dialog_return\ndialog_name|popup\nnetID|" .. target .. "|\nbuttonClicked|viewinv\n")
      return true
    end
  end
  -- v1.7.9: Social Portal diganti PENUH jadi UI BotHax - semua fitur asli portal
  -- (show guild member, friend list, find player, dsb.) dihapus, isinya tombol BotHax.
  local portal = tostring(varlist[1] or "")
  if portal:find("Social Portal", 1, true) and not portal:find("bh_spam", 1, true) then
    portalDialog("hub")   -- v1.7.14: portal selalu dibuka dari layar utama (hub)
    return true   -- blok dialog asli, tampilkan UI BotHax
  end
  if not cfg.auto_respawn then
    return false
  end
  local body = tostring(varlist[1] or "")
  if body:find("Where would you like to go?", 1, true) then
    RunThread(function()
      Sleep(150)
      respawn()
    end)
    return true   -- blok dialog death
  end
  return false
end

local function hookWorldTouch(x, y)
  local px, py
  if type(x) == "table" then
    px, py = x.x, x.y
  else
    px, py = x, y
  end
  if not px or not py then
    return false
  end
  -- v1.7 Gem Detector: tampilkan jumlah gems di tile yang disentuh
  F.gemTouch(px, py)
  -- v1.7 Click-to-Teleport (/tp): sentuh display box (atau semua tile) = pindah ke sana
  if cfg.tp_click then
    local tx, ty = floor(px / 32), floor(py / 32)
    local ok, tile = pcall(GetTile, tx, ty)
    local fg = ok and type(tile) == "table" and tonumber(tile.fg) or 0
    if cfg.tp_click_all or fg == 1422 or fg == 2488 then
      RunThread(function()
        local sx, sy
        if cfg.tp_return then
          local me = localPlayer()
          if me and me.pos then
            sx, sy = floor(me.pos.x / 32), floor(me.pos.y / 32)
          end
        end
        F.sendTileEffect(tx * 32 + 16, ty * 32 + 16)
        pcall(FindPath, tx, ty)
        if cfg.tp_return and sx and sy then
          Sleep(math.max(80, math.min(10000, cfg.tp_return_delay or 3000)))
          pcall(FindPath, sx, sy)
        end
      end)
      return true
    end
  end
  if not (cfg.touch_pull or cfg.touch_kick) then
    return false
  end
  local netid, name = playerAtTile(floor(px / 32), floor(py / 32))
  if not netid then
    return false
  end
  if cfg.touch_pull then
    wrenchAction(netid, "pull")
    overlay("`2Pulled `w" .. tostring(name or "?"))
  else
    wrenchAction(netid, "kick")
    overlay("`4Kicked `w" .. tostring(name or "?"))
  end
  return true
end

local function hookSendPacketRaw(p)
  if type(p) ~= "table" then
    return false
  end
  if p.type == 11 and cfg.anti_pickup and not bypassPickup then
    return true
  end
  -- v1.7.10: Take Chat manual - kamu sendiri mengambil lock (jalan / klik di atas pile,
  -- mis. taruhan di display box) -> "XyrF Collected 1 BLACK" ke semua player,
  -- tanpa perlu Auto Collect. Paket pickup milik bot (bypassPickup) sudah diurus
  -- oleh fiturnya masing-masing (auto collect / /take / game host).
  if p.type == 11 and not bypassPickup then
    pcall(manualTakeChat, p)
  end
  if p.type == 3 and Host.hostSetupPunch(p) then
    return true
  end
  -- v1.7 Auto Champ: pukul roulette wheel -> pakai Champagne dulu, lalu kirim ulang pukulannya
  if p.type == 3 and F.autoChamp(p) then
    return true
  end
  -- v1.7 Punch Effect: paket state (type 20) dari player sendiri. Effect hanya untuk layar sendiri:
  -- paket asli tetap dikirim (return false), salinan dengan punch id baru dikirim ke client lokal.
  if p.type == 20 and not X.punchSending then
    local me = localPlayer()
    local myNet = me and tonumber(me.netid)
    if myNet and tonumber(p.netid) == myNet then
      local c = {}
      for k, v in pairs(p) do
        c[k] = v
      end
      X.punchPkt = c
      if (tonumber(cfg.punch_effect) or 0) > 0 then
        c.dropped = cfg.punch_effect
        if c.punchid ~= nil then
          c.punchid = cfg.punch_effect
        end
        X.punchSending = true
        pcall(SendPacketRaw, true, c)
        X.punchSending = false
      end
    end
  end
  -- v1.7 Gem Detector: gems jatuh di tile -> tampilkan jumlahnya sebentar kemudian
  if cfg.gemdetect and p.type == 14 and p.value == ITEM.GEMS and p.x and p.y then
    F.gemPacket(p.x, p.y)
  end
  if cfg.btk_anti_balloon and p.type == 20 and p.value == 16777216 then
    return true
  end
  -- v1.7.13: Punch Cek Gems (/pcek) - pukul tile = umumkan gems yang drop di tile itu.
  -- Pukulan tetap dikirim normal (block tetap pecah). Tile vend & telepon dilewati
  -- (punya fitur pukulan sendiri), dan tidak jalan saat game host sedang berlangsung.
  if p.type == 3 and p.value == 18 and cfg.punch_gemcek and not ui.hostBusy and p.px and p.py then
    local ok, tile = pcall(GetTile, p.px, p.py)
    local fg = ok and type(tile) == "table" and tonumber(tile.fg) or 0
    if not VEND[fg] and fg ~= (tonumber(cfg.tele_id) or 3898) then
      F.punchGemCek(p.px, p.py)
    end
  end
  if p.type == 3 and p.value == 18 and cfg.vend_buy and vendBuy(p.px, p.py) then
    return true
  end
  -- v1.7.3: pukul tile telepon = auto convert semua DL jadi BGL
  if p.type == 3 and p.value == 18 and cfg.tele_punch and p.px and p.py then
    local ok, tile = pcall(GetTile, p.px, p.py)
    if ok and type(tile) == "table" and tonumber(tile.fg) == (tonumber(cfg.tele_id) or 3898) then
      F.convertDLtoBGL()
      return true
    end
  end
  -- v1.7.11 Punch Collect (/pc, seperti Marvel "punch gems"): pukul tile yang ada
  -- object-nya (gems / lock / item) = diambil otomatis. Gems yang jatuh setelah
  -- pukulan (hasil break) diambil lewat watcher 2 detik. Paket pukulan tetap
  -- dikirim (block tetap pecah normal).
  if p.type == 3 and p.value == 18 and cfg.punch_collect and p.px and p.py then
    local pcx, pcy = p.px, p.py
    RunThread(function()
      punchCollectTile(pcx, pcy)
      for _ = 1, 8 do
        if not cfg.punch_collect or cfg.anti_pickup or ui.hostBusy then
          return
        end
        Sleep(250)
        punchCollectTile(pcx, pcy)
      end
    end)
  end
  -- v1.7.3 (/idchand): item yang dipasang berikutnya menjadi ID chand untuk Host Casino
  if p.type == 3 and X.idchandArmed and p.value ~= 18 and p.value ~= 32 then
    X.idchandArmed = false
    cfg.chand_id = floor(tonumber(p.value) or 340)
    log("`2ID chand tersimpan: " .. cfg.chand_id .. " `w(dipakai Host Casino)")
    overlay("`2[Chand] ID " .. cfg.chand_id .. " tersimpan")
  end
  -- v1.7.3 (/wr): wrench blok = cek gems, wrench tile kosong = convert DL > BGL
  if p.type == 3 and p.value == 32 and cfg.wrench_cek and p.px and p.py then
    local ok, tile = pcall(GetTile, p.px, p.py)
    local fg = ok and type(tile) == "table" and tonumber(tile.fg) or 0
    if fg == 0 then
      F.convertDLtoBGL()
      return true
    end
    -- telepon & vend punya fitur sendiri lewat wrench, jangan diganggu
    if fg ~= (tonumber(cfg.tele_id) or 3898) and not VEND[fg] then
      F.gemCheckNow(cfg.gem_row_only and p.py or nil)
      return true
    end
  end
  if p.type == 3 and ((cfg.tp_ctrl_click and ctrlHeld()) or (cfg.tp_shift_click and shiftHeld())) then
    local x, y = p.px, p.py
    if x and y then
      RunThread(function() pcall(FindPath, x, y) end)
    end
    return true
  end
  return false
end

local function hookDraw(dt)
  local d = tonumber(dt) or 0
  if d > 0.0001 then
    ui.frameMs = (ui.frameMs or 0) + math.min(d, 1) * 1000
    ui.frames = ui.frames + 1
    ui.ft = ui.ft + d
    if ui.ft >= 0.25 then
      ui.fps = floor(ui.frames / ui.ft + 0.5)
      ui.frames, ui.ft = 0, 0
    end
  end
  if ImGui == nil or ImGui.Begin == nil then
    if not ui.noImGui then
      ui.noImGui = true
      log("`4ImGui tidak tersedia, pakai menu di Social Portal")
    end
    return
  end
  if cfg.fps_hud and not cfg.ui_open and type(drawFpsHud) == "function" then
    pcall(drawFpsHud)
  end
  if not cfg.ui_open or type(renderUI) ~= "function" then
    return
  end
  local ok, err = pcall(renderUI)
  if not ok and nowMs() - ui.errAt > 3000 then
    ui.errAt = nowMs()
    log("`4[UI error] " .. tostring(err))
  end
end

-- ================= UI : FREE SCRIPT (Neo-Luxury Cyber Minimalism) =================
do
local function vec2(x, y)
  local ok, v = pcall(ImVec2, x, y)
  if ok and v then return v end
  return {x = x, y = y}
end
local function vec4(r, g, b, a)
  local ok, v = pcall(ImVec4, r, g, b, a or 1)
  if ok and v then return v end
  return {x = r, y = g, z = b, w = a or 1}
end

local RGB = {Purple = {0.61, 0.36, 1.00}, Ice = {0.45, 0.82, 1.00}}
local C = {
  white = vec4(0.91, 0.92, 0.95), grey = vec4(0.62, 0.65, 0.70), dim = vec4(0.38, 0.40, 0.46),
  green = vec4(0.45, 0.90, 0.70), red = vec4(1.00, 0.45, 0.52), yellow = vec4(0.96, 0.80, 0.45),
  bg = vec4(0.012, 0.012, 0.018, 0.96), panel = vec4(0.055, 0.058, 0.072, 0.88),
  frame = vec4(0.10, 0.105, 0.125), hover = vec4(0.16, 0.17, 0.20), line = vec4(0.62, 0.65, 0.70, 0.16),
  clear = vec4(0, 0, 0, 0)
}
C.cyan = C.grey
local accentName
local function applyAccent()
  if accentName == cfg.ui_accent then return end
  accentName = RGB[cfg.ui_accent] and cfg.ui_accent or "Purple"
  cfg.ui_accent = accentName
  local a = RGB[accentName]
  C.accent = vec4(a[1], a[2], a[3], 1)
  C.accent2 = vec4(a[1] * 0.45, a[2] * 0.45, a[3] * 0.45, 1)
  C.glow = vec4(a[1], a[2], a[3], 0.20)
end

local IMCOL = (ImGui and ImGui.Col) or rawget(_G, "ImGuiCol") or {}
local IMVAR = (ImGui and ImGui.StyleVar) or rawget(_G, "ImGuiStyleVar") or {}
local function S(n) return floor(n * (tonumber(cfg.ui_scale) or 100) / 100 + 0.5) end

local function pushCol(name, fallback, c)
  return type(ImGui.PushStyleColor) == "function" and type(ImGui.PopStyleColor) == "function"
    and pcall(ImGui.PushStyleColor, IMCOL[name] or fallback, c) and 1 or 0
end
local function popCol(n) if n > 0 then pcall(ImGui.PopStyleColor, n) end end
local function pushVar(name, fallback, v)
  local id = IMVAR[name] or fallback
  return id and type(ImGui.PushStyleVar) == "function" and type(ImGui.PopStyleVar) == "function"
    and pcall(ImGui.PushStyleVar, id, v) and 1 or 0
end
local function popVar(n) if n > 0 then pcall(ImGui.PopStyleVar, n) end end

local function text(v) pcall(ImGui.Text, tostring(v)) end
local function colored(c, v) if not pcall(ImGui.TextColored, c, tostring(v)) then text(v) end end
-- keterangan dibungkus otomatis bila executor mendukung TextWrapped
local function hint(v)
  local n = pushCol("Text", 0, C.grey)
  if type(ImGui.TextWrapped) ~= "function" or not pcall(ImGui.TextWrapped, (tostring(v):gsub("%%", "%%%%"))) then
    text(v)
  end
  popCol(n)
end
local function separator() pcall(ImGui.Separator) end
local function spacing() pcall(ImGui.Spacing) end
local function sameLine(x, gap) pcall(ImGui.SameLine, x or 0, gap or 6) end

local function rawButton(label, w, h)
  local ok, r = pcall(ImGui.Button, label, vec2(w, h))
  if not ok then ok, r = pcall(ImGui.Button, label) end
  return ok and r == true
end

-- klik halus + pesan singkat di header
local function feedback(msg)
  ui.toast, ui.toastAt = msg, nowMs()
  if cfg.ui_sound and type(SendVariantList) == "function" then
    local me = localPlayer()
    if me and me.netid then
      pcall(SendVariantList, {[0] = "OnPlayPositioned", [1] = "audio/click.wav"}, me.netid)
    end
  end
end

local function btnS(label, w, h)
  local r = rawButton(label, (w or -1) > 0 and S(w) or -1, S(h and h > 30 and h or 30))
  if r then feedback((label:gsub("##.*", ""))) end
  return r
end
local function btn(label) return btnS(label, 0, 30) end
local function btnA(label, _, w)
  local n = pushCol("Button", 21, C.accent2) + pushCol("ButtonHovered", 22, C.accent)
  local r = btnS(label, w, 32)
  popCol(n)
  return r
end

-- toggle switch beranimasi; "Nama (deskripsi)##id" dipecah jadi nama + deskripsi
local knob = {}
local function chk(label, value)
  value = value == true
  local shown, id = label:match("^(.-)##(.*)$")
  shown = shown or label
  id = id or label
  local name, desc = shown:match("^(.-)%s*(%b())%s*$")
  name = name or shown
  local k = knob[id] or {p = value and 1 or 0, t = nowMs()}
  knob[id] = k
  local now, goal = nowMs(), value and 1 or 0
  local step = cfg.ui_anim and (now - k.t) / 140 or 1
  k.p = goal > k.p and math.min(goal, k.p + step) or math.max(goal, k.p - step)
  k.t = now
  local pos = floor(k.p * 4 + 0.5)
  local n = pushCol("Button", 21, value and C.accent2 or C.frame)
    + pushCol("ButtonHovered", 22, value and C.accent or C.hover)
    + pushCol("Text", 0, value and C.white or C.dim)
  local r = pushVar("FrameRounding", 3, S(14))
  local pressed = rawButton(string.rep(" ", pos) .. "O" .. string.rep(" ", 4 - pos) .. "###sw_" .. id, S(54), S(28))
  popVar(r)
  popCol(n)
  if name ~= "" then
    sameLine(0, 10)
    colored(value and C.white or C.grey, name)
    sameLine()
    colored(value and C.accent or C.dim, value and "aktif" or "nonaktif")
  end
  if desc then hint("    " .. desc:sub(2, -2)) end
  if pressed then
    value = not value
    feedback((name ~= "" and name or "Slot") .. (value and " diaktifkan" or " dimatikan"))
  end
  return value
end
local toggle = chk

local function sld(label, value, lo, hi)
  local name, id = label:match("^(.-)##(.*)$")
  hint(name or label)
  pcall(ImGui.PushItemWidth, -1)
  local ok, changed, v = pcall(ImGui.SliderInt, "##" .. (id or label), floor(tonumber(value) or lo), lo, hi)
  pcall(ImGui.PopItemWidth)
  if ok and changed and tonumber(v) then return floor(tonumber(v)) end
  return value
end
local function inputText(label, value, maxLen)
  local name, id = label:match("^(.-)##(.*)$")
  hint(name or label)
  pcall(ImGui.PushItemWidth, -S(50))
  local ok, changed, v = pcall(ImGui.InputText, "##" .. (id or label), tostring(value or ""), maxLen or 128)
  pcall(ImGui.PopItemWidth)
  if ok and changed and v ~= nil then return tostring(v) end
  return value
end

local function choice(current, items, prefix)
  local result = current
  for i, it in ipairs(items) do
    if i > 1 then sameLine() end
    local n = current == it and pushCol("Button", 21, C.accent2) or 0
    if btnS(it .. "##" .. prefix .. i, 90, 30) and current ~= it then result = it end
    popCol(n)
  end
  return result
end

local function child(id, w, h, border, fn)
  if type(ImGui.BeginChild) ~= "function" or not pcall(ImGui.BeginChild, id, vec2(w, h), border) then
    fn()
    return
  end
  pcall(ImGui.SetWindowFontScale, (tonumber(cfg.ui_scale) or 100) / 100)
  local ok, err = pcall(fn)
  if not ok then colored(C.red, "UI error: " .. tostring(err)) end
  pcall(ImGui.EndChild)
end

-- garis gradient tipis (ungu -> ice)
local function gradient(width)
  local r = pushVar("FrameRounding", 3, 0)
  for i = 0, 15 do
    local t, a, b = i / 15, RGB.Purple, RGB.Ice
    local c = vec4(a[1] + (b[1] - a[1]) * t, a[2] + (b[2] - a[2]) * t, a[3] + (b[3] - a[3]) * t, 0.85)
    local n = pushCol("Button", 21, c) + pushCol("ButtonHovered", 22, c) + pushCol("ButtonActive", 23, c)
    if i > 0 then sameLine(0, 0) end
    rawButton("##g" .. i, math.max(1, floor(width / 16)), 2)
    popCol(n)
  end
  popVar(r)
end

local SECTIONS = {
{id="Movement", tab="AUTOMATION", icon="MV", name="Movement", desc="ModFly, ghost, respawn, teleport", keys={"modfly", "ghost", "auto_respawn"}, draw=function()
  local v
  v = toggle("ModFly (noclip)", cfg.modfly)
  if v ~= cfg.modfly then
    setModfly(v)
  end
  v = chk("Ghost Mode", cfg.ghost)
  if v ~= cfg.ghost then
    toggleGhost()
  end
  cfg.auto_respawn = chk("Auto Respawn (saat mati)", cfg.auto_respawn)
  cfg.tp_ctrl_click = chk("Teleport dengan CTRL + Klik", cfg.tp_ctrl_click)
  cfg.tp_shift_click = chk("Teleport dengan SHIFT + Klik", cfg.tp_shift_click)
end},
{id="Auto Collect", tab="FARMING", icon="AC", name="Auto Collect", desc="Ambil item dan lock otomatis", keys={"auto_collect", "punch_collect", "anti_pickup"}, draw=function()
  local v
  v = toggle("Auto Collect", cfg.auto_collect)
  if v ~= cfg.auto_collect then
    cfg.auto_collect = v
    refreshThreads()
  end
  v = toggle("Punch Collect /pc (pukul tile gems/item = diambil)", cfg.punch_collect)
  if v ~= cfg.punch_collect then
    cfg.punch_collect = v
  end
  cfg.collect_range = sld("Range (tile)##cr", cfg.collect_range, 1, 10)
  cfg.collect_delay = sld("Delay (ms)##cd", cfg.collect_delay, 50, 2000)
  cfg.anti_pickup = chk("Anti Pickup (blokir collect manual)", cfg.anti_pickup)
  hint("Pusat scan")
  local mode = choice(cfg.collect_mode, {"around", "tile"}, "cm")
  if mode ~= cfg.collect_mode then
    cfg.collect_mode = mode
  end
  if cfg.collect_mode == "tile" then
    cfg.collect_tile_x = sld("Tile X##ctx", cfg.collect_tile_x, 0, 999)
    cfg.collect_tile_y = sld("Tile Y##cty", cfg.collect_tile_y, 0, 999)
    if btnS("Set tile ke posisi saya##cthere", 200, 26) then
      local me = localPlayer()
      if me and me.pos then
        cfg.collect_tile_x = floor(me.pos.x / 32)
        cfg.collect_tile_y = floor(me.pos.y / 32)
      end
    end
    sameLine()
    if btnS("Kumpulkan dari tile ini##ctgo", 200, 26) then
      RunThread(function()
        local got = collectArea(cfg.collect_range)
        log("`wCustom collect: `2" .. got .. " item")
      end)
    end
  end
  cfg.collect_filter = inputText("Hanya item ID (koma, kosong = semua)##cfilter", cfg.collect_filter, 120)
  if btnS("Hanya lock##cflock", 150, 24) then
    cfg.collect_filter = tostring(ITEM.WORLD_LOCK) .. "," .. tostring(ITEM.DIAMOND_LOCK) .. "," .. tostring(ITEM.BLUE_GEM_LOCK) .. "," .. tostring(ITEM.BLACK_GEM_LOCK)
  end
  sameLine()
  if btnS("Semua item##cfall", 150, 24) then
    cfg.collect_filter = ""
  end
end},
{id="Spin Label", tab="AUTOMATION", icon="SP", name="Spin Label", desc="Label hasil roulette", keys={"spin_mode", "short_spin", "auto_champ"}, draw=function()
  local v
  local spin = choice(cfg.spin_mode, {"reme", "leme", "qeme"}, "game")
  if spin == cfg.spin_mode then
    spin = choice(cfg.spin_mode, {"lewa", "sleme", "ceme"}, "game2")
  end
  if spin == cfg.spin_mode then
    spin = choice(cfg.spin_mode, {"hol", "all"}, "game3")
  end
  if spin ~= cfg.spin_mode then
    setSpinMode(spin)
  end
  if GAMES[cfg.spin_mode] then
    hint(GAMES[cfg.spin_mode].help)
    if btnS("Matikan spin label##game_off", 180, 24) then
      setSpinMode("")
    end
  end
  cfg.short_spin = chk("Short Spin (teks spin singkat, /sspin)##sspin", cfg.short_spin)
  cfg.auto_champ = chk("Auto Champ (pakai Champagne sebelum spin roulette, /achamp)##achamp", cfg.auto_champ)
  if cfg.spin_mode == "hol" and btnS("Reset hitungan HOL (/holr)##holr", 200, 24) then
    X.hol = {}
    log("`wHitungan HOL direset")
  end
end},
{id="Visual", tab="AUTOMATION", icon="VS", name="Visual & Gems", desc="Gem detector, skin, anti lag, title", keys={"gemdetect", "punch_gemcek", "gem_auto", "wrench_cek", "tp_click", "blink_skin", "anti_lag", "anti_slave"}, draw=function()
  local v
  cfg.gemdetect = chk("Gem Detector (jumlah gems di tile, /gemdetect)##gemd", cfg.gemdetect)
  cfg.punch_gemcek = chk("Punch Cek Gems (pukul tile = umumkan gems di tile, /pcek)##pcek", cfg.punch_gemcek)
  -- v1.7.2: Auto Cek Gems - gems hasil break diumumkan otomatis
  v = toggle("Auto Cek Gems (umumkan gems hasil break, /autogems)##agm", cfg.gem_auto)
  if v ~= cfg.gem_auto then
    cfg.gem_auto = v
    F.refreshExtraThreads()
    log("`wAuto Cek Gems: " .. stateText(cfg.gem_auto))
  end
  if cfg.gem_auto then
    cfg.gem_auto_chat = chk("Umumkan juga di chat (semua player lihat, /gemchat)##agmc", cfg.gem_auto_chat)
    local gmode = choice(cfg.gem_auto_mode, {"tinggi", "rendah"}, "agmm")
    if gmode ~= cfg.gem_auto_mode then
      cfg.gem_auto_mode = gmode
      log("`wMode gems: " .. gmode .. " menang")
    end
    hint("tinggi = gems terbanyak menang, rendah = terkecil")
    cfg.gem_auto_maks = sld("Batas kalah MAKS (/gemmaks)##agmk", cfg.gem_auto_maks, 0, 50)
    cfg.gem_area_w = sld("Jangkauan kiri/kanan (tile)##agw", cfg.gem_area_w, 1, 30)
    cfg.gem_area_h = sld("Jangkauan atas/bawah (tile)##agh", cfg.gem_area_h, 1, 20)
    hint("Area dihitung dari posisi kamu saat gems terdeteksi")
  end
  -- v1.7.3: fitur lainnya
  v = toggle("Wrench Cek (blok = cek gems, tile kosong = convert DL > BGL, /wr)##wrck", cfg.wrench_cek)
  if v ~= cfg.wrench_cek then
    cfg.wrench_cek = v
    log("`wWrench Cek: " .. stateText(cfg.wrench_cek))
  end
  if cfg.wrench_cek then
    cfg.gem_row_only = chk("Hitung hanya baris yang di-wrench (/gembaris)##gbrs", cfg.gem_row_only)
  end
  cfg.tele_punch = chk("Pukul telepon = convert semua DL > BGL (/teleid <id>)##tpch", cfg.tele_punch)
  cfg.chat_tag = chk("Tag BotHax di depan chat (/tag)##ctag", cfg.chat_tag)
  v = toggle("Click-to-Teleport (/tp)##tpc", cfg.tp_click)
  if v ~= cfg.tp_click then
    cfg.tp_click = v
    log("`wClick-to-Teleport: " .. stateText(cfg.tp_click))
  end
  if cfg.tp_click then
    cfg.tp_click_all = chk("Semua tile (default hanya display box)##tpa", cfg.tp_click_all)
    cfg.tp_return = chk("Kembali ke posisi awal setelah teleport##tpr", cfg.tp_return)
    if cfg.tp_return then
      cfg.tp_return_delay = sld("Delay kembali (ms)##tprd", cfg.tp_return_delay, 80, 10000)
    end
  end
  v = toggle("Blink Skin (/blinkskin)##blsk", cfg.blink_skin)
  if v ~= cfg.blink_skin then
    F.setBlinkSkin(v)
  end
  v = toggle("Anti Lag (/antilag)##alag", cfg.anti_lag)
  if v ~= cfg.anti_lag then
    F.setAntiLag(v)
  end
  v = toggle("Anti Slave (sembunyikan spammer slave, /slave)##asl", cfg.anti_slave)
  if v ~= cfg.anti_slave then
    F.setAntiSlave(v)
  end
  cfg.block_sdb = chk("Block SDB (sembunyikan broadcast SB, /bsdb)##bsdb", cfg.block_sdb)
  v = toggle("Rank Title ([Mods] / [Admin] / [Player] di nama, /titles)##rt", cfg.rank_titles)
  if v ~= cfg.rank_titles then
    cfg.rank_titles = v
    F.refreshNames()
  end
  v = toggle("Spin Title (angka spin terakhir di nama, /spintitle)##st", cfg.spin_titles)
  if v ~= cfg.spin_titles then
    cfg.spin_titles = v
    if not v then
      X.spin = {}
    end
    F.refreshNames()
  end
  v = toggle("Ping Tag (ping di nama sendiri, /pingtag)##pt", cfg.ping_tag)
  if v ~= cfg.ping_tag then
    cfg.ping_tag = v
    F.refreshNames()
    F.refreshExtraThreads()
  end
end},
{id="Punch Effect", tab="AUTOMATION", icon="PE", name="Punch Effect", desc="Efek pukulan di layar sendiri", keys={}, draw=function()
  local v
  hint("Effect pukulan hanya terlihat di layar sendiri.  0 = normal.")
  for i, p in ipairs(F.PUNCH_PRESETS) do
    if (i - 1) % 3 ~= 0 then
      sameLine()
    end
    if btn((cfg.punch_effect == p[1] and ">> " or "") .. p[2] .. "##pe" .. i) then
      F.setPunchEffect(p[1])
    end
  end
  X.pePending = sld("Custom Punch ID (0-255)##peid", X.pePending or cfg.punch_effect, 0, 255)
  if btnS("Terapkan Punch ID##peapply", 190, 26) then
    F.setPunchEffect(X.pePending)
  end
  sameLine()
  if btnS("Reset##pereset", 90, 26) then
    F.setPunchEffect(0)
  end
end},
{id="Pesan Chat", tab="AUTOMATION", icon="CH", name="Pesan Chat", desc="Chat otomatis saat drop, ambil, pull", keys={"drop_chat_public", "take_chat", "pull_chat"}, draw=function()
  local v
  cfg.drop_chat = chk("Pesan chat saat drop lock (layar sendiri)", cfg.drop_chat)
  v = toggle("Pesan chat ke semua player saat drop lock (/wd /dd /bd /bb /da)", cfg.drop_chat_public)
  if v ~= cfg.drop_chat_public then
    cfg.drop_chat_public = v
    if not v and threads["dropchat"] then
      dropPending = {}
    end
  end
  if cfg.drop_chat_public then
    cfg.drop_chat_delay = sld("Delay antar pesan drop (ms)##dcd", cfg.drop_chat_delay, 500, 10000)
  end
  v = toggle("Pesan chat semua player saat ambil lock (manual + auto collect)", cfg.take_chat)
  if v ~= cfg.take_chat then
    cfg.take_chat = v
    if not v and threads["takechat"] then
      takePending = {}
    end
  end
  if cfg.take_chat then
    hint("Ambil lock sendiri (jalan / klik di atas pile, mis. display box) = \"Collected\" semua player lihat, tanpa Auto Collect")
    cfg.take_chat_delay = sld("Delay antar pesan (ms)##tcd", cfg.take_chat_delay, 500, 10000)
  end
  v = toggle("Pesan chat saat pull player (semua player lihat)", cfg.pull_chat)
  if v ~= cfg.pull_chat then
    cfg.pull_chat = v
    if not v then
      pullPending = {}
    end
  end
  if cfg.pull_chat then
    hint("Contoh: XyrF Gas Juragan?   <me> = nama kamu (GetUserName), <name> = nama player yang di-pull")
    cfg.pull_chat_text = inputText("Teks pesan pull##pct", cfg.pull_chat_text, 200)
    cfg.pull_chat_delay = sld("Delay antar pesan pull (ms)##pcd", cfg.pull_chat_delay, 500, 10000)
  end
  spacing()
  hint("Hotkey: INSERT = UI, HOME = ModFly, END = Auto Collect")
end},
{id="Aksi Cepat", tab="AUTOMATION", icon="QA", name="Aksi Player", desc="Pull all dan respawn", keys={}, draw=function()
  local v
  if btnA("Pull All##pullall", C.accent2, 160) then
    RunThread(pullAll)
  end
  sameLine()
  if btnS("Respawn##respawn", 160, 30) then
    respawn()
  end
end},
{id="Auto Pull", tab="AUTOMATION", icon="AP", name="Auto Pull", desc="Tarik player yang baru masuk", keys={"auto_pull"}, draw=function()
  local v
  cfg.auto_pull = toggle("Auto pull player yang masuk world", cfg.auto_pull)
  cfg.auto_pull_skip = inputText("Jangan pull (nama, koma)##apskip", cfg.auto_pull_skip, 200)
  hint("Admin world dan moderator otomatis dilewati  (/autopull)")
end},
{id="Sentuh Player", tab="AUTOMATION", icon="TC", name="Sentuh Player", desc="Pull atau kick lewat sentuhan", keys={"touch_pull", "touch_kick"}, draw=function()
  local v
  v = toggle("Pull player dengan menyentuhnya", cfg.touch_pull)
  if v ~= cfg.touch_pull then
    cfg.touch_pull, cfg.touch_kick = v, false
  end
  v = toggle("Kick player dengan menyentuhnya", cfg.touch_kick)
  if v ~= cfg.touch_kick then
    cfg.touch_kick, cfg.touch_pull = v, false
  end
end},
{id="Auto Wrench", tab="AUTOMATION", icon="WR", name="Auto Wrench", desc="Pull, kick, atau worldban", keys={"wrench_mode"}, draw=function()
  local v
  for _, mode in ipairs({"pull", "kick", "worldban"}) do
    local label = (cfg.wrench_mode == mode and ">> " or "") .. WRENCH_NAMES[mode] .. "##wr_" .. mode
    if btnS(label, 150, 26) then
      setWrench(mode)
    end
    if mode ~= "worldban" then
      sameLine()
    end
  end
  hint("Klik mode yang aktif sekali lagi untuk mematikan  (/wp /wk /wb)")
end},
{id="Show Modal", tab="FARMING", icon="BK", name="Modal & Bank", desc="Cek modal, bank, convert lock", keys={"show_bal"}, draw=function()
  local v
  cfg.show_bal = toggle("Show Modal: lihat modal player saat wrench (/smodal)##smodal", cfg.show_bal)
  if btnA("Buka Bank##bkopen", C.accent2, 120) then
    pcall(SendPacket, 2, "action|dialog_return\ndialog_name|popup\nbuttonClicked|bgls\n")
  end
  sameLine()
  if btnS("Total Wealth (/modal)##modalbtn", 170, 30) then
    F.showModal()
  end
  sameLine()
  if btnS("Re-pull terakhir (/repull)##repullbtn", 160, 30) then
    F.repullLast()
  end
  if btnS("1 Black -> 100 BGL (/blue)##cblue", 190, 26) then
    F.convertBlackToBlue()
  end
  sameLine()
  if btnS("100 BGL -> 1 Black (/black)##cblack", 190, 26) then
    F.convertBlueToBlack()
  end
end},
{id="Wrench Telephone", tab="FARMING", icon="TL", name="Telephone", desc="Beli dan convert lock", keys={"tele_buy_dl", "tele_buy_bgl", "tele_convert"}, draw=function()
  local v
  hint("Wrench Telephone di world = aksi otomatis (pilih salah satu)")
  local function teleToggle(label, key, mode)
    local v = toggle(label, cfg[key])
    if v ~= cfg[key] then
      F.setTelephone(mode, v)
    end
  end
  teleToggle("Beli 1 DL = 100 WL (/buydl)##tbd", "tele_buy_dl", "dl")
  teleToggle("Beli BGL (/buybgl)##tbb", "tele_buy_bgl", "bgl")
  teleToggle("Convert 100 DL -> 1 BGL (/cbgl)##tcb", "tele_convert", "conv")
end},
{id="Klik Item", tab="FARMING", icon="IV", name="Klik Inventory", desc="Drop atau trash dengan sekali klik", keys={"click_drop", "click_trash"}, draw=function()
  local v
  colored(C.red, "PERHATIAN: item langsung di-drop / dibuang saat diklik (fist, wrench, dan lock dilewati)")
  v = toggle("Click Drop: klik item = drop (/cdrop)##cdrop", cfg.click_drop)
  if v ~= cfg.click_drop then
    cfg.click_drop = v
    F.refreshExtraThreads()
  end
  v = toggle("Click Trash: klik item = trash (/ft)##ctrash", cfg.click_trash)
  if v ~= cfg.click_trash then
    cfg.click_trash = v
    F.refreshExtraThreads()
  end
end},
{id="Drop Item", tab="FARMING", icon="DI", name="Drop Item", desc="Drop item berdasarkan ID", keys={}, draw=function()
  local v
  cfg.drop_item = sld("Item ID##di", cfg.drop_item, 2, ITEM.BLACK_GEM_LOCK)
  cfg.drop_count = sld("Count##dc", cfg.drop_count, 1, 200)
  if btnA("Drop " .. cfg.drop_count .. "x item " .. cfg.drop_item .. "##dropbtn", C.green) then
    dropItem(cfg.drop_item, cfg.drop_count)
  end
  if btnS("WL##dwl", 60, 24) then
    cfg.drop_item = ITEM.WORLD_LOCK
  end
  sameLine()
  if btnS("DL##ddl", 60, 24) then
    cfg.drop_item = ITEM.DIAMOND_LOCK
  end
  sameLine()
  if btnS("BGL##dbgl", 60, 24) then
    cfg.drop_item = ITEM.BLUE_GEM_LOCK
  end
end},
{id="Fast Drop", tab="FARMING", icon="FD", name="Fast Drop Lock", desc="Drop WL, DL, BGL, Black", keys={}, draw=function()
  local v
  if btnS("WL##fdwl", 100, 28) then
    dropWorldLock(cfg.drop_count)
  end
  sameLine()
  if btnS("DL##fddl", 100, 28) then
    dropDiamondLock(cfg.drop_count)
  end
  sameLine()
  if btnS("BGL##fdbgl", 100, 28) then
    dropBlueGemLock(cfg.drop_count)
  end
  sameLine()
  if btnS("Black##fdbb", 100, 28) then
    dropBlackLock(cfg.drop_count)
  end
  if btnS("Drop Semua Lock##fda", -1, 28) then
    dropAllLocks()
  end
  hint("Perintah: /wd /dd /bd /bb <jumlah>   /da = drop semua")
end},
{id="Punch Vend", tab="FARMING", icon="PV", name="Punch Vend", desc="Pukul vend langsung beli", keys={"vend_buy", "vend_chat"}, draw=function()
  local v
  colored(C.red, "PERHATIAN: saat aktif, pukul vend = LANGSUNG BELI tanpa konfirmasi")
  v = toggle("Punch Vend to Buy##pvb", cfg.vend_buy)
  if v ~= cfg.vend_buy then
    setVendBuy(v)
  end
  cfg.vend_amount = sld("Jumlah beli##pvbamt", cfg.vend_amount, 1, 2000)
  cfg.vend_chat = chk("Chat pembelian (\"Berhasil Membeli <item> <jumlah>\", semua player lihat)##pvbc", cfg.vend_chat)
  hint("Vending Machine / DigiVend  |  /pvb = toggle  /amount <n> = jumlah  /pvbchat = chat")
end},
{id="Auto Spam", tab="AUTOMATION", icon="AS", name="Auto Spam", desc="Pesan bergantian multi slot", keys={"spam_enabled"}, draw=function()
  local v
  v = toggle("Auto Spam##sp", cfg.spam_enabled)
  if v ~= cfg.spam_enabled then
    setSpam(v)
  end
  cfg.spam_rainbow = chk("Rainbow Spam (warna per huruf)##sprb", cfg.spam_rainbow)
  cfg.spam_random_color = chk("Random Color Spam (warna acak per pesan)##sprc", cfg.spam_random_color)
  hint("Pesan dikirim bergantian dari slot aktif, jeda per slot (min 200 ms)")
  for i, s in ipairs(cfg.spam_slots) do
    s.active = chk("##spa_" .. i, s.active ~= false)
    sameLine()
    s.text = inputText("Pesan " .. i .. "##spt_" .. i, s.text or "", 120)
    s.delay = sld("Delay " .. i .. " (ms)##spd_" .. i, s.delay or 3000, 200, 60000)
  end
  if #cfg.spam_slots < SPAM_MAX_SLOTS and btnS("[+] Tambah slot##spadd", 150, 24) then
    cfg.spam_slots[#cfg.spam_slots + 1] = {active = true, text = "", delay = 3000}
  end
  if #cfg.spam_slots > 1 then
    sameLine()
    if btnS("[-] Hapus slot terakhir##sprem", 180, 24) then
      cfg.spam_slots[#cfg.spam_slots] = nil
    end
  end
  sameLine()
  if btnS("Kirim sekali##sonce", 120, 24) then
    local slots = spamActiveSlots()
    if #slots > 0 then
      say(spamFormatText(slots[1].text))
    end
  end
end},
{id="Rainbow", tab="AUTOMATION", icon="SK", name="Skin Effect", desc="Rainbow dan blink skin", keys={"rainbow_skin", "blink_skin"}, draw=function()
  local v
  v = toggle("Rainbow Skin", cfg.rainbow_skin)
  if v ~= cfg.rainbow_skin then
    cfg.rainbow_skin = v
    if v then
      cfg.blink_skin = false
    end
    refreshThreads()
  end
  v = toggle("Blink Skin (/blinkskin)", cfg.blink_skin)
  if v ~= cfg.blink_skin then
    F.setBlinkSkin(v)
  end
  cfg.rainbow_delay = sld("Speed (ms)##rbd", cfg.rainbow_delay, 60, 1000)
end},
{id="Custom Hotkey", tab="AUTOMATION", icon="HK", name="Custom Hotkey", desc="8 slot perintah cepat", keys={}, draw=function()
  local v
  hint("Klik [Set] lalu tekan tombol.  ESC = batal,  DEL / Backspace = kosongkan.")
  hint("Command dijalankan seperti diketik di chat, mis. /btk check  /wd 10  /res")
  for i, h in ipairs(cfg.hotkeys) do
    local hasKey = (tonumber(h.key) or 0) > 0
    h.enabled = chk("##hke_" .. i, h.enabled == true)
    sameLine()
    if btnS((X.capture == i and ">> menunggu tombol...##hks_" .. i or "[Set]##hks_" .. i), 170, 24) then
      X.capture = i
    end
    sameLine()
    if btnS("[Clear]##hkc_" .. i, 70, 24) then
      cfg.hotkeys[i] = {key = 0, cmd = "", enabled = false}
      if X.capture == i then
        X.capture = nil
      end
    end
    sameLine()
    colored(hasKey and C.green or C.red, hasKey and F.keyName(h.key) or "Not Set")
    h.cmd = inputText("Command##hkcmd_" .. i, h.cmd or "", 60)
  end
  cfg.hotkey_cooldown = sld("Cooldown repeat (ms)##hkcd", cfg.hotkey_cooldown, 100, 5000)
end},
{id="Calculator", tab="SETTINGS", icon="CA", name="Calculator", desc="Hitung cepat", keys={}, draw=function()
  local v
  X.calcInput = inputText("Hitung##calc", X.calcInput or "", 60)
  sameLine()
  if btnS(" = ##calcrun", 44, 26) then
    F.calcRun(X.calcInput)
  end
  if X.calcResult ~= "" then
    colored(C.green, X.calcResult)
  end
  hint("Contoh: 28x28   12.5+5.2   100/3   1.500-250   (x  *  +  -  /)")
end},
{id="Mag Scan", tab="FARMING", icon="MG", name="Mag Scan", desc="Hitung stok Magplant", keys={}, draw=function()
  local v
  if X.mag.running then
    colored(C.yellow, "Scanning... (" .. #X.mag.mags .. " magplant terbaca di " .. X.mag.world .. ")")
  elseif #X.mag.mags > 0 then
    hint("Hasil scan " .. X.mag.world .. "  (" .. #X.mag.mags .. " magplant):")
  else
    hint("Scan semua Magplant 5000 di world dan hitung stock tiap item.")
  end
  if btnA("Mulai Scan##magstart", C.accent2, 130) then
    F.magScanStart()
  end
  sameLine()
  if btnS("Stop##magstop", 70, 30) then
    X.mag.running = false
  end
  sameLine()
  if btnS("Export .txt##magexp", 110, 30) then
    F.magScanExport()
  end
  if #X.mag.mags > 0 then
    local sum, order = F.magSummary()
    for i, id in ipairs(order) do
      if i > 15 then
        break
      end
      colored(C.grey, string.format("%2d. %s (ID %d): %d di %d magplant", i, X.plainName(sum[id].name), id, sum[id].stock, sum[id].count))
    end
  end
end},
{id="FPS", tab="SETTINGS", icon="FP", name="Performa", desc="FPS limit, HUD, relog", keys={"fps_hud"}, draw=function()
  local v
  X.peFps = sld("FPS limit (0 = tanpa batas)##fpsl", X.peFps or cfg.fps_limit, 0, 240)
  if btnS("Terapkan FPS Limit##fpsa", 190, 26) then
    F.setFpsLimit(X.peFps)
  end
  cfg.fps_hud = chk("FPS HUD (tampil walau UI tertutup)##fpshud", cfg.fps_hud)
  if btnS("Cek FPS & Ping (/myfps)##myfps", 180, 26) then
    F.showPing()
  end
  sameLine()
  if btnS("Relog (/rl)##rl", 100, 26) then
    F.relog()
  end
end},
{id="Host Casino", tab="B.J TOOLS", icon="HC", name="Status Meja", desc="Taruhan, pot, dan tax", keys={}, draw=function()
  local v
  local P = cfg.btk_pos
  -- taruhan dihitung tiap 300 ms (GetObjectList cukup berat untuk tiap frame)
  if nowMs() - (ui.hostBetsAt or 0) > 300 then
    ui.hostBetsAt = nowMs()
    local b1, b2 = 0, 0
    if P.p1box and P.p1box.x and P.p1box.x ~= 0 and P.p2box and P.p2box.x and P.p2box.x ~= 0 then
      b1, b2 = Host.hostBet(P.p1box.x, P.p1box.y), Host.hostBet(P.p2box.x, P.p2box.y)
    end
    ui.hostP1, ui.hostP2 = b1, b2
  end
  hint("BTK = gems terbanyak menang   |   BJ = total gems sedekat mungkin dengan 21")
  if Host.st.busy or Host.st.active then
    colored(C.yellow, Host.hostStatusText())
    local function st(stand, choice)
      if stand then return "STAND" end
      if choice == "g" then return "HIT" end
      if choice == "s" then return "STAND" end
      return "..."
    end
    colored(C.grey, string.format("%s: %d gems [%s]  |  %s: %d gems [%s]",
      Host.st.p1name, Host.st.g1, st(Host.st.standing.left, Host.st.choice.left),
      Host.st.p2name, Host.st.g2, st(Host.st.standing.right, Host.st.choice.right)))
  else
    colored(C.grey, Host.hostStatusText())
  end
  local b1, b2 = ui.hostP1 or 0, ui.hostP2 or 0
  local potWl = (b1 > 0 and b1 == b2) and b1 * 2 or (Host.st.pot or 0)
  local taxWl, payWl = Host.hostTaxOf(potWl)
  colored(C.green, string.format("P1 %.2f DL  |  P2 %.2f DL  ->  pot %.2f DL, tax %d%% (%s), pemenang %s",
    b1 / 100, b2 / 100, potWl / 100, cfg.bj_tax, Host.hostFmtWL(taxWl), Host.hostFmtWL(payWl)))
  colored(C.grey, "Host bag: " .. Host.hostFmtWL(Host.hostBackpackWL() or 0)
    .. (type(GetItemCount) ~= "function" and "  (GetItemCount tidak tersedia)" or ""))
end},
{id="Auto Host", tab="B.J TOOLS", icon="AH", name="Auto Host", desc="Mulai dan bayar otomatis", keys={"host_auto"}, draw=function()
  local v
  local v = chk("Auto Host##hauto", cfg.host_auto)
  if v ~= cfg.host_auto then
    Host.setHostAuto(v)
  end
  for _, m in ipairs({"BTK", "BJ"}) do
    if m ~= "BTK" then
      sameLine()
    end
    if btn((cfg.host_mode == m and ">> " or "") .. "Auto " .. m .. "##hmode_" .. m) then
      Host.setHostMode(m)
    end
  end
  colored(C.grey, "Saat taruhan kedua box sama dan kedua player berdiri di samping box-nya, game langsung dimulai.")
  colored(C.grey, "Auto Host juga otomatis cek gems dan membayar pemenang.")
  colored(C.grey, "Tanpa Auto Host: /btk (atau /bj), lalu /btk check dan /btk drop manual.")
end},
{id="Kontrol game", tab="B.J TOOLS", icon="KG", name="Kontrol Game", desc="BTK, BJ, cek gems, batas bet", keys={}, draw=function()
  local v
  if btn("Mulai BTK##hbtk") then
    Host.hostStart("BTK")
  end
  sameLine()
  if btn("Mulai BJ##hbj") then
    Host.hostStart("BJ")
  end
  sameLine()
  if btn("Cek Gems##hcheck") then
    Host.hostManualCheck()
  end
  sameLine()
  if btn((Host.hostConfirmArmed("btk_drop") and "Konfirmasi: DROP!##hdrop" or "Drop Pemenang##hdrop")) then
    Host.hostManualDrop()
  end
  sameLine()
  if btn((Host.hostConfirmArmed("btk_end") and "Konfirmasi: STOP##hend" or "Batalkan##hend")) then
    Host.hostManualEnd()
  end
  cfg.bj_tax = sld("Tax %##htax", cfg.bj_tax, 0, 50)
  cfg.btk_min_bet_dl = sld("Min bet (DL, 0 = tanpa batas)##hmin", cfg.btk_min_bet_dl, 0, 5000)
  cfg.btk_max_bet_dl = sld("Max bet (DL, 0 = tanpa batas)##hmax", cfg.btk_max_bet_dl, 0, 50000)
end},
{id="Host Manual", tab="B.J TOOLS", icon="HM", name="Host Manual", desc="Take, Win P1/P2, reset pot", keys={}, draw=function()
  local v
  if Host.st.manual.taken then
    local mtax, mpay = Host.hostTaxOf(Host.st.manual.pot)
    colored(C.yellow, string.format("Pot di tangan: P1 %s + P2 %s = %s  |  tax %d%% = %s  |  bayar %s  (/win1 /win2)",
      Host.hostFmtWL(Host.st.manual.bet1), Host.hostFmtWL(Host.st.manual.bet2), Host.hostFmtWL(Host.st.manual.pot),
      cfg.bj_tax, Host.hostFmtWL(mtax), Host.hostFmtWL(mpay)))
  else
    colored(C.grey, "Belum ada taruhan di tangan - /take setelah kedua player drop taruhan")
  end
  if btnA("Take##htake", C.accent2, 110) then
    Host.hostManualTake()
  end
  sameLine()
  if btn("Win P1##hwin1") then
    Host.hostManualWin(1)
  end
  sameLine()
  if btn("Win P2##hwin2") then
    Host.hostManualWin(2)
  end
  sameLine()
  if btn("Reset Pot##hpotrs") then
    Host.hostManualReset()
  end
  hint("Take = ambil taruhan P1 & P2 (box + tile player)   /win1 /win2 = bayar di tile pemenang")
end},
{id="Start Host", tab="B.J TOOLS", icon="3R", name="Host 3 Ronde", desc="Host otomatis maks 21", keys={}, draw=function()
  local v
  hint("Auto: tunggu taruhan P1 & P2 sama besar -> ambil -> tiap ronde 1 chand per player")
  hint("di tile yang sama -> 3 ronde: total gems terbanyak <= 21 menang -> bayar otomatis")
  if Host.st.sh.running then
    colored(C.green, "Berjalan - /stophost untuk berhenti (taruhan game aktif dikembalikan)")
  else
    colored(C.grey, "Tidak berjalan - butuh posisi /pos1 /pos2 (atau /btkset)")
  end
  if btnA("Start Host##hshstart", C.accent2, 130) then
    Host.hostStarthost()
  end
  sameLine()
  if btn("Stop##hshstop") then
    Host.hostStophost()
  end
end},
{id="Setup posisi", tab="B.J TOOLS", icon="PS", name="Setup Posisi", desc="Tile box, chand, home, tax, mag", keys={}, draw=function()
  local v
  if Host.st.setup then
    if Host.st.setup.step then
      colored(C.yellow, "Setup terpandu [" .. Host.st.setup.step .. "/8]: pukul tile " .. Host.HOST_POS_LABEL[Host.HOST_SETUP_STEPS[Host.st.setup.step]])
    else
      colored(C.yellow, "Pukul tile untuk: " .. Host.HOST_POS_LABEL[Host.st.setup.name])
    end
    sameLine()
    if btn("Batal##hsCancel") then
      Host.st.setup = nil
    end
  end
  if btn("Simpan P1 (/pos1)##hs_p1") then
    Host.hostSavePosFromSelf(1)
  end
  sameLine()
  if btn("Simpan P2 (/pos2)##hs_p2") then
    Host.hostSavePosFromSelf(2)
  end
  hint("Berdiri di atas display box player lalu klik: tile kamu pijak = tile player, di bawah kaki = display box")
  if btn("Setup terpandu 8 tile##hsGuide") then
    Host.hostSetPendingPos("btk")
  end
  sameLine()
  if btn("Home##hs_home") then
    Host.hostSetPendingPos("home")
  end
  sameLine()
  if btn("Tax##hs_tax") then
    Host.hostSetPendingPos("tax")
  end
  sameLine()
  if btn("Magplant##hs_mag") then
    Host.hostSetPendingPos("mag")
  end
  for i, name in ipairs(Host.HOST_SETUP_STEPS) do
    if i > 1 then
      sameLine()
    end
    local mark = (Host.st.setup and Host.st.setup.name == name) and ">> " or ""
    if btn(mark .. Host.HOST_POS_LABEL[name] .. "##hs_" .. name) then
      Host.hostSetPendingPos(name)
    end
  end
  for _, name in ipairs(Host.HOST_POS_NAMES) do
    local p = Host.hostPos(name)
    if p then
      colored(C.green, Host.HOST_POS_LABEL[name] .. ": (" .. p.x .. ", " .. p.y .. ")")
    else
      colored(C.red, Host.HOST_POS_LABEL[name] .. ": belum diset")
    end
  end
  colored(C.grey, "Box = tempat taruhan (display box), Chand = tile chandelier yang dipecahkan pemain")
end},
{id="Chandelier", tab="B.J TOOLS", icon="CD", name="Chandelier", desc="Sumber chand dan remote", keys={"btk_auto_take_remote", "btk_anti_balloon"}, draw=function()
  local v
  for i, s in ipairs({"auto", "magplant", "chandelier"}) do
    if i > 1 then
      sameLine()
    end
    if btn((cfg.btk_chand_source == s and ">> " or "") .. s .. "##hsrc_" .. s) then
      cfg.btk_chand_source = s
    end
  end
  colored(C.grey, "auto = Magplant Remote dulu, Chandelier cadangan  |  magplant = remote saja  |  chandelier = Chandelier saja")
  cfg.btk_auto_take_remote = chk("Ambil remote otomatis dari Magplant 5000##hrem", cfg.btk_auto_take_remote)
  if btn("Ambil Remote sekarang##htake") then
    Host.hostTakeRemote()
  end
  colored(C.grey, "Remote: " .. tostring(itemCount(Host.MAGPLANT_REMOTE) or "?") .. "  |  Chandelier: " .. tostring(itemCount(Host.CHANDELIER) or "?"))
  cfg.btk_anti_balloon = chk("Anti Balloon##hbal", cfg.btk_anti_balloon)
end},
{id="Iklan Host", tab="B.J TOOLS", icon="AD", name="Iklan Host", desc="Iklan otomatis", keys={"host_ad_enabled"}, draw=function()
  local v
  v = chk("Host Ads##had", cfg.host_ad_enabled)
  if v ~= cfg.host_ad_enabled then
    Host.setHostAds(v)
  end
  cfg.host_ad_text = inputText("Teks iklan##hadt", cfg.host_ad_text, 120)
  cfg.host_ad_interval = sld("Interval (detik)##hadi", cfg.host_ad_interval, 20, 600)
  colored(C.grey, "{min} diganti min bet.  Perintah: /hostad  /hostadtext <teks>  /hostadset <detik>")
end},
{id="Statistik", tab="B.J TOOLS", icon="ST", name="Statistik", desc="Game, tax, volume, refund", keys={}, draw=function()
  local v
  colored(C.grey, string.format("Game: %d  |  Tax: %s  |  Volume: %s  |  Refund: %d",
    Host.st.stats.games, Host.hostFmtWL(Host.st.stats.tax_wl), Host.hostFmtWL(Host.st.stats.volume_wl), Host.st.stats.refunds))
  if btn("Reset statistik##hrs") then
    Host.st.stats.games, Host.st.stats.tax_wl, Host.st.stats.volume_wl, Host.st.stats.refunds = 0, 0, 0, 0
  end
  colored(C.grey, "Simpan Config di tab Info agar posisi & pengaturan host tersimpan")
end},
{id="Hotkey", tab="ABOUT", icon="HK", name="Hotkey & Perintah", desc="Daftar tombol dan command", keys={}, draw=function()
  local v
  hint("FREE SCRIPT v" .. VERSION .. " - berbasis BotHax. Config: " .. CFG_FILE)
  hint("INSERT = buka/tutup UI    HOME = ModFly    END = Auto Collect")
  hint("/bh  /modfly  /ghost  /collect  /antipickup")
  hint("/pullall  /reme  /leme  /qeme  /dropchat  /takechat  /pvb  /pvbchat  /amount")
  hint("/autospam  /startspam  /stopspam  (slot pesan: Automation > Auto Spam)")
  hint("/wd  /dd  /bd  /bb  /da  /res  /ui")
  hint("/btk  /bj  /btkset  /autohost  /hostmode  /hostad")
  hint("--- v1.7 ---")
  hint("/lewa /sleme /ceme /hol /allmode /sspin /achamp /cmp   (Automation)")
  hint("/tp /gemdetect /autogems /pe <id> /setskin <r> <g> <b> /blinkskin /antilag /slave")
  hint("--- v1.7.2: Auto Cek Gems ---")
  hint("/autogems - auto umumkan gems hasil break chand (angka di tile + Kiri/Kanan = WIN)")
  hint("/gemchat - umum di chat   /gemmode - tinggi/rendah   /gemmaks <n> - batas kalah")
  hint("/gemarea <lebar> <tinggi> - area deteksi dari posisi kamu   (default 8 x 5 tile)")
  hint("--- v1.7.3 ---")
  hint("/wr - wrench blok = cek gems, tile kosong = convert DL > BGL   /gembaris - per baris")
  hint("/cek - cek gems sekarang   /gems - ambil semua gems di sekitar   /convert - DL > BGL")
  hint("/idchand - simpan ID chand   /teleid <id> - id telepon   /tag - tag chat   /menu")
  hint("--- v1.7.4 ---")
  hint("/pos1 /pos2 - simpan posisi player BJ: berdiri di atas display box player lalu ketik")
  hint("--- v1.7.5 ---")
  hint("/take - ambil taruhan P1 & P2 (tile player + box)   /win1 /win2 - bayar di tile pemenang")
  hint("/stax <persen> - set tax host, contoh /stax 5 = 5% (pot 10000 WL -> tax 500 WL)")
  hint("/winreset - buang pot pending   /take pot = taruhan round itu saja (tidak menumpuk)")
  hint("--- v1.7.8 ---")
  hint("/starthost - auto host 3 ronde chand, total gems terbanyak <= 21 menang   /stophost - stop")
  hint("/cek - kalau /pos1 /pos2 diset: gems P1 vs P2 + siapa unggul (maks 21)")
  hint("--- v1.7.9 ---")
  hint("Social Portal = UI FREE SCRIPT penuh (fitur asli portal dihapus)   /menu = dialog FREE SCRIPT")
  hint("--- v1.7.14 ---")
  hint("Portal hub: seksi berikon Host Manual / Host Casino / Cheat / Player / Gems / Lainnya")
  hint("Menu Host Manual: status box P1/P2 + pot + tax, Set P1/P2, TAKE, WIN P1/P2, input tax")
  hint("/titles /spintitle /pingtag /bsdb /smodal /cdrop /ft")
  hint("/blue /black /cbgl /buydl /buybgl /bank /dp /wt <bgl> /modal   (Farming)")
  hint("/wrp /wrk /wrb /repull /cp   /calcu 28x28 /hotkey /magscan")
  hint("/fps <n> /fpshud /myfps /ping /rl   (Automation / Settings)")
  hint("--- v1.7.10 ---")
  hint("/takechat - ambil lock manual (jalan / klik pile, mis. display box) = \"Collected\"")
  hint("semua player lihat tanpa Auto Collect   nama lock: WL / DL / BGL / BLACK")
  hint("--- v1.7.11 ---")
  hint("/pc - Punch Collect: pukul tile yang ada gems/item = diambil otomatis")
  hint("gems hasil break juga diambil (watcher 2 detik)   off saat Anti Pickup / game host")
  hint("--- v1.7.12 ---")
  hint("/pullchat - pesan chat saat pull player (\"Gas Juragan?\", semua player lihat)")
  hint("/pullchattext <teks> - ganti teksnya: <me> = nama kamu, <name> = nama yang di-pull")
  hint("--- v1.7.13 ---")
  hint("/pcek - pukul tile = umumkan gems yang drop di tile itu (semua player lihat)")
  hint("/pvbchat - toggle chat pembelian vend: \"Berhasil Membeli <item> <jumlah>\"")
end},
}

local TABS = {
  {"HOME", "<>"}, {"FARMING", "##"}, {"AUTOMATION", ">>"},
  {"B.J TOOLS", "21"}, {"SETTINGS", "::"}, {"ABOUT", "i "}
}
local ALIAS = {Cheat = "AUTOMATION", Player = "AUTOMATION", Misc = "AUTOMATION", Tools = "AUTOMATION",
  Host = "B.J TOOLS", Info = "ABOUT"}
local opened = {}

-- kartu fitur yang bisa dibuka (expandable panel)
local function card(s)
  local on = 0
  for _, k in ipairs(s.keys) do
    local v = cfg[k]
    if v == true or (type(v) == "string" and v ~= "") then on = on + 1 end
  end
  local open = opened[s.id]
  local n = pushCol("Button", 21, open and C.frame or C.panel)
  if rawButton("[" .. s.icon .. "]  " .. s.name .. "   " .. (open and "-" or "+") .. "###card_" .. s.id, -1, S(36)) then
    opened[s.id] = not open
    feedback(s.name)
  end
  popCol(n)
  hint(s.desc)
  if #s.keys > 0 then
    colored(on > 0 and C.accent or C.dim, on > 0 and ("AKTIF " .. on .. "/" .. #s.keys) or "NONAKTIF")
  end
  if opened[s.id] then
    pcall(ImGui.Indent, S(8))
    local ok, err = pcall(s.draw)
    if not ok then colored(C.red, "UI error: " .. tostring(err)) end
    pcall(ImGui.Unindent, S(8))
  end
  separator()
end

local ACTIVE_KEYS = {"modfly", "ghost", "auto_respawn", "auto_collect", "punch_collect", "anti_pickup",
  "auto_pull", "touch_pull", "touch_kick", "spam_enabled", "rainbow_skin", "blink_skin", "gem_auto",
  "wrench_cek", "tp_click", "anti_lag", "anti_slave", "take_chat", "pull_chat", "drop_chat_public",
  "vend_buy", "host_auto", "host_ad_enabled", "fps_hud"}

local function ping()
  if nowMs() - ui.pingAt > 500 then
    ui.pingAt = nowMs()
    local ok, p = pcall(GetPing)
    ui.ping = ok and floor(tonumber(p) or 0) or 0
  end
  return ui.ping
end

local function drawHome(w)
  local me = localPlayer()
  colored(C.white, "Selamat datang, " .. X.plainName(tostring(me and me.name or "Player")))
  hint("Semua sistem dikendalikan dari panel ini.")
  local cw, ch = floor((w - 8) / 2), S(84)
  local active = 0
  for _, k in ipairs(ACTIVE_KEYS) do
    if cfg[k] then active = active + 1 end
  end
  local up = floor((nowMs() - ui.startAt) / 1000)
  local function tile(id, title, big, small, c)
    child("##t_" .. id, cw, ch, true, function()
      colored(C.grey, title)
      colored(c or C.white, big)
      colored(C.dim, small)
    end)
  end
  tile("status", "Status script", me and "ONLINE" or "MENUNGGU", Host.st.busy and "Host sedang sibuk" or "Siap dipakai", me and C.green or C.yellow)
  sameLine(0, 8)
  tile("world", "World", currentWorld(), me and me.pos and ("Tile " .. floor(me.pos.x / 32) .. ", " .. floor(me.pos.y / 32)) or "-")
  tile("run", "Runtime", string.format("%02d:%02d:%02d", floor(up / 3600), floor(up / 60) % 60, up % 60), ui.fps .. " FPS / " .. ping() .. " ms")
  sameLine(0, 8)
  tile("feat", "Fitur aktif", active .. " / " .. #ACTIVE_KEYS, "spin: " .. (cfg.spin_mode ~= "" and cfg.spin_mode or "off"), C.accent)
  spacing()
  colored(C.grey, "Aksi cepat")
  local v = chk("ModFly##qfly", cfg.modfly)
  if v ~= cfg.modfly then setModfly(v) end
  v = chk("Auto Collect##qac", cfg.auto_collect)
  if v ~= cfg.auto_collect then
    cfg.auto_collect = v
    refreshThreads()
  end
  if btnA("Pull All##qpull", nil, 100) then RunThread(pullAll) end
  sameLine()
  if btnS("Respawn##qres", 100) then respawn() end
  sameLine()
  if btnS("Simpan##qsave", 100) then saveConfig() end
end

local function drawUiSettings()
  cfg.ui_scale = sld("UI scale (%)##uiscale", cfg.ui_scale, 70, 150)
  hint("Accent color")
  cfg.ui_accent = choice(cfg.ui_accent, {"Purple", "Ice"}, "acc")
  cfg.ui_anim = chk("Animasi##uianim", cfg.ui_anim)
  cfg.ui_sound = chk("Suara klik##uisnd", cfg.ui_sound)
  if btnS("Reset UI##uireset", 130) then
    cfg.ui_scale, cfg.ui_accent, cfg.ui_anim, cfg.ui_sound = 100, "Purple", true, false
    ui.resetSize = true
  end
  sameLine()
  if btnA("Simpan Config##uisave", nil, 150) then saveConfig() end
  separator()
end

local function page(w)
  local tab = cfg.tab
  if tab == "HOME" then
    drawHome(w)
    return
  end
  if tab == "SETTINGS" then drawUiSettings() end
  for _, s in ipairs(SECTIONS) do
    if s.tab == tab then card(s) end
  end
end

local function header(w)
  colored(C.white, "FREE SCRIPT")
  sameLine(0, 10)
  colored(cfg.ui_anim and (nowMs() % 2000 < 1400) and C.green or C.dim, "o")
  sameLine(0, 4)
  colored(localPlayer() and C.green or C.yellow, localPlayer() and "ONLINE" or "OFFLINE")
  sameLine(0, 10)
  colored(C.dim, "v" .. VERSION)
  sameLine(w - S(72), 0)
  if rawButton("_###fs_min", S(32), S(28)) then ui.mini = true end
  sameLine(0, 6)
  if rawButton("X###fs_close", S(32), S(28)) then
    cfg.ui_open = false
    overlay("`8[FREE SCRIPT] UI ditutup - tekan INSERT atau ketik /ui")
  end
  if ui.toast and nowMs() - ui.toastAt < 1800 then
    colored(C.accent, ui.toast)
  else
    colored(C.grey, "PREMIUM SCRIPT INTERFACE")
  end
  gradient(w)
end

local function nav()
  for i, t in ipairs(TABS) do
    local active = cfg.tab == t[1]
    local glow = active and (cfg.ui_anim and math.min(1, (nowMs() - ui.tabAt) / 220) or 1) or 0
    local c = active and C.accent or C.clear
    local n = pushCol("Button", 21, c) + pushCol("ButtonHovered", 22, c)
    rawButton("##bar" .. i, 3, S(34) * math.max(0.2, glow))
    popCol(n)
    sameLine(0, 5)
    n = pushCol("Button", 21, active and C.glow or C.clear) + pushCol("Text", 0, active and C.white or C.grey)
    if rawButton(t[2] .. "  " .. t[1] .. "###nav" .. i, -1, S(34)) and not active then
      cfg.tab, ui.tabAt = t[1], nowMs()
      feedback(t[1])
    end
    popCol(n)
  end
end

local function content()
  if ui.shownTab ~= cfg.tab then ui.shownTab, ui.tabAt = cfg.tab, nowMs() end
  local fade = cfg.ui_anim and math.min(1, (nowMs() - ui.tabAt) / 200) or 1
  local n = pushVar("Alpha", nil, 0.2 + 0.8 * fade)
  -- satu child per halaman: posisi scroll tiap halaman tersimpan sendiri
  child("##page_" .. cfg.tab, 0, 0, false, function()
    local ok, width = pcall(ImGui.GetWindowWidth)
    page((tonumber(width) or S(360)) - S(18))
  end)
  popVar(n)
end

local function body()
  if ui.mini then
    if rawButton("FREE SCRIPT  +###fs_restore", S(150), S(32)) then ui.mini = false end
    return
  end
  local ok, w = pcall(ImGui.GetWindowWidth)
  w = (tonumber(w) or S(520)) - 24
  header(w)
  local since = nowMs() - ui.startAt
  if cfg.ui_anim and since < 900 then
    spacing()
    hint("Memuat antarmuka")
    gradient(math.max(16, w * since / 900))
    return
  end
  if type(ImGui.BeginChild) == "function" then
    child("##fs_nav", S(140), 0, true, nav)
    sameLine()
    content()
  else
    for i, t in ipairs(TABS) do
      if i > 1 and i ~= 4 then sameLine() end
      if btn(t[1] .. "##nav" .. i) then cfg.tab = t[1] end
    end
    page(w)
  end
end

renderUI = function()
  applyAccent()
  ui.startAt = ui.startAt or nowMs()
  ui.tabAt = ui.tabAt or nowMs()
  cfg.tab = ALIAS[cfg.tab] or cfg.tab
  local scale = tonumber(cfg.ui_scale) or 100
  if not ui.init then
    ui.init, ui.mini = true, false
  end
  -- ukuran diatur ulang hanya saat scale / mini / reset berubah, selain itu bebas di-resize
  local key = scale .. tostring(ui.mini)
  if not ui.mini then
    local first = ImGui.Cond and ImGui.Cond.FirstUseEver or _G.ImGuiCond_FirstUseEver or 4
    local always = ImGui.Cond and ImGui.Cond.Always or _G.ImGuiCond_Always or 1
    pcall(ImGui.SetNextWindowPos, vec2(40, 50), first)
    local cond = (ui.sizeKey ~= key or ui.resetSize) and always or first
    pcall(ImGui.SetNextWindowSize, vec2(S(520), S(390)), cond)
    ui.resetSize = false
  end
  ui.sizeKey = key

  local cols = pushCol("WindowBg", 2, C.bg) + pushCol("ChildBg", 3, C.panel) + pushCol("Border", 5, C.line)
    + pushCol("Text", 0, C.white) + pushCol("Button", 21, C.frame) + pushCol("ButtonHovered", 22, C.hover)
    + pushCol("ButtonActive", 23, C.accent) + pushCol("FrameBg", 7, C.frame) + pushCol("FrameBgHovered", 8, C.hover)
    + pushCol("FrameBgActive", 9, C.hover) + pushCol("SliderGrab", 30, C.accent)
    + pushCol("SliderGrabActive", 31, C.accent) + pushCol("Separator", 43, C.line)
  local vars = pushVar("WindowRounding", 1, 12) + pushVar("FrameRounding", 3, 8)
    + pushVar("ChildRounding", 4, 10) + pushVar("WindowBorderSize", 5, 1)

  -- flag: 1 NoTitleBar, 64 AlwaysAutoResize (mode mini)
  local ok = pcall(ImGui.Begin, ui.mini and "###fs_mini" or "###fs_main", true, ui.mini and 65 or 1)
  if not ok then ok = pcall(ImGui.Begin, "FREE SCRIPT") end
  if ok then
    pcall(ImGui.SetWindowFontScale, scale / 100)
    local drawn, err = pcall(body)
    if not drawn then colored(C.red, "UI error: " .. tostring(err)) end
    pcall(ImGui.End)
  end
  popVar(vars)
  popCol(cols)
end

drawFpsHud = function()
  applyAccent()
  pcall(ImGui.SetNextWindowPos, vec2(16, 16), ImGui.Cond and ImGui.Cond.Always or 1)
  local ok = pcall(ImGui.Begin, "##fs_fps", true, 1403)
  if not ok then return end
  colored(C.accent, ui.fps .. " FPS")
  sameLine()
  colored(C.grey, ping() .. " ms")
  pcall(ImGui.End)
end
end

-- ================= HOTKEY THREAD =================
local function hotkeyThread()
  local keys = {VK.INSERT, VK.HOME, VK.END}
  local last = {}
  local hkLast = {}
  local cooldownUntil = 0
  -- v1.7: tunggu satu tombol untuk slot hotkey custom (ESC = batal, DEL / Backspace = kosongkan)
  local function captureKey(slot)
    overlay("`e[Hotkey] Tekan tombol untuk slot " .. slot .. "  (ESC = batal, DEL = kosongkan)")
    local picked, waited = nil, 0
    while waited < 8000 do
      for vk = 8, 222 do
        if vk ~= 1 and vk ~= 2 and vk ~= 4 and vk ~= 5 and vk ~= 6 and keyDown(vk) then
          picked = vk
          break
        end
      end
      if picked then
        break
      end
      Sleep(30)
      waited = waited + 30
    end
    if picked == 27 then
      overlay("`7[Hotkey] Dibatalkan")
    elseif picked == 8 or picked == 46 then
      cfg.hotkeys[slot] = {key = 0, cmd = "", enabled = false}
      overlay("`4[Hotkey] Slot " .. slot .. " dikosongkan")
    elseif picked then
      for i, h in ipairs(cfg.hotkeys) do
        if i ~= slot and tonumber(h.key) == picked then
          overlay("`4[Hotkey] Tombol " .. F.keyName(picked) .. " sudah dipakai slot " .. i)
          picked = nil
          break
        end
      end
      if picked then
        cfg.hotkeys[slot] = {key = picked, cmd = tostring(cfg.hotkeys[slot] and cfg.hotkeys[slot].cmd or ""), enabled = true}
        overlay("`2[Hotkey] Slot " .. slot .. " = " .. F.keyName(picked))
      end
    else
      overlay("`8[Hotkey] Tidak ada tombol ditekan")
    end
  end
  while not ui.dead do
    Sleep(80)
    if X.capture and type(GetAsyncKeyState) == "function" and cfg.hotkeys[X.capture] then
      local slot = X.capture
      captureKey(slot)
      X.capture = nil
      -- tombol yang masih ditahan setelah capture tidak langsung dijalankan
      local h = cfg.hotkeys[slot]
      hkLast[slot] = h ~= nil and (h.key or 0) > 0 and keyDown(h.key)
      for _, vk in ipairs(keys) do
        last[vk] = keyDown(vk)
      end
    end
    local t = nowMs()
    for _, vk in ipairs(keys) do
      local down = keyDown(vk)
      if down and not last[vk] and t >= cooldownUntil then
        cooldownUntil = t + 400
        if vk == VK.INSERT then
          if cfg.ui_open then cfg.ui_open = false else openUI() end
        elseif vk == VK.HOME then
          setModfly(not cfg.modfly)
        elseif vk == VK.END then
          cfg.auto_collect = not cfg.auto_collect
          refreshThreads()
          log("`wAuto Collect: " .. stateText(cfg.auto_collect))
        end
      end
      last[vk] = down
    end
    -- v1.7: hotkey custom
    for i, h in ipairs(cfg.hotkeys) do
      local key = tonumber(h.key) or 0
      if h.enabled and key > 0 and type(h.cmd) == "string" and h.cmd ~= "" then
        local down = keyDown(key)
        if down and not hkLast[i] and t >= cooldownUntil then
          cooldownUntil = t + math.max(100, tonumber(cfg.hotkey_cooldown) or 300)
          local c = h.cmd
          if c:sub(1, 1) ~= "/" then
            c = "/" .. c
          end
          log("`w[Hotkey " .. i .. "] " .. c)
          RunThread(function()
            -- jalankan lewat pemroses chat; kalau bukan perintah BotHax, kirim sebagai chat biasa
            if not F.execChat(c) then
              pcall(SendPacket, 2, "action|input\n|text|" .. c .. "\n")
            end
          end)
        end
        hkLast[i] = down
      end
    end
  end
end

-- ================= START =================
local function guard(name, fn)
  return function(...)
    local ok, r = pcall(fn, ...)
    if not ok then
      if nowMs() - ui.hookErrAt > 3000 then
        ui.hookErrAt = nowMs()
        log("`4[hook " .. name .. "] " .. tostring(r))
      end
      return false
    end
    return r
  end
end

-- ================= WELCOME DIALOG =================
local function welcomeDialog()
  local me = localPlayer()
  local name = tostring(me and me.name or "")
  -- buang kode warna dan karakter pemisah dialog
  name = name:gsub("`.", ""):gsub("[|%c]", "")
  if name == "" then
    name = "Player"
  end
  local dialog = table.concat({
    "set_default_color|`o",
    "add_label_with_icon|big|`wWelcome Back `2" .. name .. "``|left|242|",
    "add_spacer|small|",
    "add_smalltext|`9FREE SCRIPT v" .. VERSION .. " berhasil dijalankan.|left|",
    "add_smalltext|`oKetik `2/bh`` untuk melihat daftar perintah.|left|",
    "add_spacer|small|",
    "end_dialog|bothax_welcome||OK|",
  }, "\n") .. "\n"
  pcall(SendVariantList, {[0] = "OnDialogRequest", [1] = dialog}, -1)
end

local function start()
  -- hapus hook versi lama kalau script dijalankan ulang
  for _, h in ipairs({"bothax_cmd", "bothax_var", "bothax_touch", "bothax_raw", "bothax_draw"}) do
    pcall(RemoveHook, h)
  end
  for name in pairs(threads) do
    stopThread(name)
  end

  -- matikan thread milik instance sebelumnya (script dijalankan ulang)
  if type(_G.__BotHaxStop) == "function" then
    pcall(_G.__BotHaxStop)
  end
  _G.__BotHaxStop = function()
    ui.dead = true
    cfg.spam_enabled, cfg.host_auto, cfg.host_ad_enabled, cfg.auto_collect = false, false, false, false
    cfg.rainbow_skin, cfg.blink_skin, cfg.ping_tag, cfg.click_drop, cfg.click_trash = false, false, false, false, false
    cfg.take_chat, cfg.drop_chat_public, cfg.pull_chat = false, false, false
    pullPending = {}
    local names = {}
    for name in pairs(threads) do names[#names + 1] = name end
    for _, name in ipairs(names) do stopThread(name) end
  end

  loadConfig()

  pcall(AddHook, "OnDraw", "bothax_draw", guard("draw", hookDraw))
  pcall(AddHook, "OnSendPacket", "bothax_cmd", guard("cmd", hookSendPacket))
  pcall(AddHook, "OnVariant", "bothax_var", guard("var", hookVariant))
  pcall(AddHook, "OnWorldTouch", "bothax_touch", guard("touch", hookWorldTouch))
  pcall(AddHook, "OnSendPacketRaw", "bothax_raw", guard("raw", hookSendPacketRaw))

  setModfly(cfg.modfly)          -- terapkan ModFly dari config ke cheat bawaan client
  cfg.ghost = false               -- state ghost tidak bisa diketahui, mulai dari off
  refreshThreads()
  -- v1.7: terapkan pengaturan fitur tambahan dari config
  F.refreshExtraThreads()
  if cfg.anti_lag then
    F.setAntiLag(true)
  end
  if (tonumber(cfg.fps_limit) or 0) > 0 and type(SetFPSLimit) == "function" then
    pcall(SetFPSLimit, cfg.fps_limit)
  end
  if cfg.rank_titles or cfg.spin_titles or cfg.ping_tag then
    RunThread(function()
      Sleep(2000)      -- tunggu daftar player world terisi
      F.refreshNames()
    end)
  end
  startThread("hotkey", hotkeyThread)

  welcomeDialog()
  overlay("`2[FREE SCRIPT] v" .. VERSION .. " loaded")
  log("`2FREE SCRIPT v" .. VERSION .. " siap! Ketik /bh untuk bantuan")
  if not cfg.ui_open then
    log("`8UI tertutup - tekan INSERT atau ketik /ui")
  end
end

RunThread(function()
  -- tunggu sampai player login sebelum pasang hook
  local waited = 0
  local me = localPlayer()
  while (not me or not me.userid) and waited < 15000 do
    Sleep(200)
    waited = waited + 200
    me = localPlayer()
  end
  local ok, err = pcall(start)
  if not ok then
    log("`4Gagal start: " .. tostring(err))
    overlay("`4[FREE SCRIPT] gagal start, cek console")
  end
end)

end
-- ===== AKHIR FREE SCRIPT =====


-- ===== SCRIPT BAWAAN: AUTO GEIGER (isi asli, tidak diubah) =====
local function runGeiger()
--ORIGINAL BY Swipez#8871 (hola_senor AKA Swipez)
-- [[ RinucCommunity: dialog info yang muncul sekali saat script di-run ]] --
do
    local ad = [[set_default_color|`w
add_label_with_icon|small|`8RinucCommunity|left|2918|
add_spacer|small|
add_label_with_icon|small|`6Report Bug Script|left|1368|
add_label_with_icon|small|`3Request Script|left|1368|
add_spacer|small|
add_url_button||`qDiscord``|NOFLAGS|https://discord.gg/5zhJvfpMy|`$RinucCommunity.|0|0|
add_smalltext|`9Need more scripts?! Join now!|
add_quick_exit|]]
    pcall(SendVariantList, {[0] = "OnDialogRequest", [1] = ad})
end

--[[ GWK v10 CHANGELOG:
    + UseItemTrash + TrashThreshold (auto-trash junk items di MainStep, tidak perlu ke world save)
    + UseLuckySpot + LuckySpots 6 titik tetap (fase pre-check sebelum chase redPos)
    + Semua setting baru masuk Save/Load Config
]]

WebHook = "" --link webhook
DiscordID = "" -- opsional: ping <@ID> di content
NotifyName = "GWK Geiger Bot"
NotifyVersion = "1.0"
ThumbnailUrl = "" -- opsional
WebhookNotifyStart = true
WebhookNotifyStop = true
WebhookOnSave = true
WebhookInterval = 0 -- menit, 0 = off

worldGeiger = "GEIGERB"
worldSave   = "SAVEGEIGERSS"

--[Drop pakai Background: isi ID background tile tempat drop, tile kosongnya dicari otomatis][0 = drop dilewati]
ItemDropBG = 570
DeadDropBG = 118
DropDir = -1

--[Take Alive Geiger dari world save][TakeGeigerBG 0 = semua Geiger yang tergeletak]
UseTakeGeiger = false
TakeGeigerBG = 0

--[Shadow Farm PNB]
UseShadowPNB = false
worldPNB = "PNBWORLD"
pnbPos = {0, 0}
ShadowOnFullAFK = false
ShadowOnReconnect = true

--[Auto Buy Geiger]
AutoBuyGeiger = true
BuyGeigerBelow = 5
MaxBuyGeiger = 50
BuyDelay = 700

--[Anti-Speedhack Movement]
UseAntiSpeed = true
AntiSpeedMsPerTile = 50
AntiSpeedMaxStep = 2
DelayStepPath = 100
RingTimeout = 15000
UseModfly = true
UseNoClipV2 = true
UseAntiPortal = true

--[Simpan item otomatis]
SaveEveryItems = 0
SaveEveryMinutes = 0

--[NEW: dari Boolua]
--[Auto trash junk items (di main loop, tidak perlu ke world save)]
UseItemTrash = false
TrashThreshold = 15

--[LuckySpot: cek 6 titik tetap dulu sebelum redPos chase]
UseLuckySpot = true
LuckySpots = {
    -- urutan zig-zag: bawah -> tengah -> atas
    {4, 25}, {14, 25}, {24, 25},
    {24, 14}, {14, 14}, {4, 14},
    {5, 5}, {14, 5}, {24, 5}
}

--------------------------------------------------------------------
-- Simpan / muat config (Android & Windows)
--------------------------------------------------------------------
CONFIG_NAME = "gwk_config.txt"
CfgState = {frame = 0, saved = "", info = "Config: belum dimuat"}

function getSavePaths(filename)
    local paths, seen = {}, {}
    local function add(p)
        if type(p) == "string" and p ~= "" and not seen[p] then
            seen[p] = true
            paths[#paths + 1] = p
        end
    end
    for _, rel in ipairs({"scripts/" .. filename, filename}) do
        local ok, p = pcall(GetAbsolutePath, rel)
        if ok then add(p) end
    end
    add("/storage/emulated/0/Android/media/com.rtsoft.growtopia/scripts/" .. filename)
    add("storage/emulated/0/Android/media/com.rtsoft.growtopia/scripts/" .. filename)
    local ok, localapp = pcall(function() return os.getenv("LOCALAPPDATA") end)
    if ok and localapp then
        add(localapp .. "\\Growtopia\\scripts\\" .. filename)
    end
    add(filename)
    return paths
end

CfgItems = {
    {"WebHook", function() return WebHook end, function(v) WebHook = v end},
    {"DiscordID", function() return DiscordID end, function(v) DiscordID = v end},
    {"NotifyName", function() return NotifyName end, function(v) NotifyName = v end},
    {"NotifyVersion", function() return NotifyVersion end, function(v) NotifyVersion = v end},
    {"ThumbnailUrl", function() return ThumbnailUrl end, function(v) ThumbnailUrl = v end},
    {"WebhookNotifyStart", function() return WebhookNotifyStart end, function(v) WebhookNotifyStart = v end},
    {"WebhookNotifyStop", function() return WebhookNotifyStop end, function(v) WebhookNotifyStop = v end},
    {"WebhookOnSave", function() return WebhookOnSave end, function(v) WebhookOnSave = v end},
    {"WebhookInterval", function() return WebhookInterval end, function(v) WebhookInterval = v end},
    {"worldGeiger", function() return worldGeiger end, function(v) worldGeiger = v end},
    {"worldSave", function() return worldSave end, function(v) worldSave = v end},
    {"worldPNB", function() return worldPNB end, function(v) worldPNB = v end},
    {"UseShadowPNB", function() return UseShadowPNB end, function(v) UseShadowPNB = v end},
    {"ShadowOnFullAFK", function() return ShadowOnFullAFK end, function(v) ShadowOnFullAFK = v end},
    {"ShadowOnReconnect", function() return ShadowOnReconnect end, function(v) ShadowOnReconnect = v end},
    {"AutoBuyGeiger", function() return AutoBuyGeiger end, function(v) AutoBuyGeiger = v end},
    {"UseAntiSpeed", function() return UseAntiSpeed end, function(v) UseAntiSpeed = v end},
    {"UseModfly", function() return UseModfly end, function(v) UseModfly = v end},
    {"UseNoClipV2", function() return UseNoClipV2 end, function(v) UseNoClipV2 = v end},
    {"UseAntiPortal", function() return UseAntiPortal end, function(v) UseAntiPortal = v end},
    {"ItemDropBG", function() return ItemDropBG end, function(v) ItemDropBG = v end},
    {"DeadDropBG", function() return DeadDropBG end, function(v) DeadDropBG = v end},
    {"UseTakeGeiger", function() return UseTakeGeiger end, function(v) UseTakeGeiger = v end},
    {"TakeGeigerBG", function() return TakeGeigerBG end, function(v) TakeGeigerBG = v end},
    {"DropDir", function() return DropDir end, function(v) DropDir = v end},
    {"BuyGeigerBelow", function() return BuyGeigerBelow end, function(v) BuyGeigerBelow = v end},
    {"MaxBuyGeiger", function() return MaxBuyGeiger end, function(v) MaxBuyGeiger = v end},
    {"BuyDelay", function() return BuyDelay end, function(v) BuyDelay = v end},
    {"AntiSpeedMsPerTile", function() return AntiSpeedMsPerTile end, function(v) AntiSpeedMsPerTile = v end},
    {"AntiSpeedMaxStep", function() return AntiSpeedMaxStep end, function(v) AntiSpeedMaxStep = v end},
    {"DelayStepPath", function() return DelayStepPath end, function(v) DelayStepPath = v end},
    {"RingTimeout", function() return RingTimeout end, function(v) RingTimeout = v end},
    {"SaveEveryItems", function() return SaveEveryItems end, function(v) SaveEveryItems = v end},
    {"SaveEveryMinutes", function() return SaveEveryMinutes end, function(v) SaveEveryMinutes = v end},
    {"UseItemTrash", function() return UseItemTrash end, function(v) UseItemTrash = v end},
    {"TrashThreshold", function() return TrashThreshold end, function(v) TrashThreshold = v end},
    {"UseLuckySpot", function() return UseLuckySpot end, function(v) UseLuckySpot = v end},
}
CfgPos = {
    {"pnbPos", function() return pnbPos end},
}

function CfgSerialize()
    local lines = {"# GWK config - format: nama=nilai (true/false, angka, teks, atau x,y)"}
    for _, it in ipairs(CfgItems) do
        local v = it[2]()
        if v == nil then v = "" end
        lines[#lines + 1] = it[1] .. "=" .. tostring(v):gsub("[\r\n]", " ")
    end
    for _, it in ipairs(CfgPos) do
        local t = it[2]()
        lines[#lines + 1] = it[1] .. "=" .. tostring(t[1]) .. "," .. tostring(t[2])
    end
    return table.concat(lines, "\n") .. "\n"
end

function SaveConfig()
    local text = CfgSerialize()
    CfgState.saved = text
    if not io then
        CfgState.info = "Config: API io tidak tersedia"
        return false
    end
    for _, path in ipairs(getSavePaths(CONFIG_NAME)) do
        local ok, fh = pcall(io.open, path, "w")
        if ok and fh then
            fh:write(text)
            fh:close()
            CfgState.info = "Config tersimpan: " .. path
            return true
        end
    end
    CfgState.info = "Config GAGAL disimpan (" .. #getSavePaths(CONFIG_NAME) .. " lokasi dicoba)"
    return false
end

function LoadConfig()
    if not io then
        CfgState.info = "Config: API io tidak tersedia, pakai setting default"
        return false
    end
    local map, posmap = {}, {}
    for _, it in ipairs(CfgItems) do map[it[1]] = it end
    for _, it in ipairs(CfgPos) do posmap[it[1]] = it end
    for _, path in ipairs(getSavePaths(CONFIG_NAME)) do
        local ok, fh = pcall(io.open, path, "r")
        if ok and fh then
            local n = 0
            for line in fh:lines() do
                local k, v = line:match("^%s*([%w_]+)%s*=%s*(.-)%s*$")
                if k then
                    local it = map[k]
                    if it then
                        local cur = it[2]()
                        if type(cur) == "boolean" then
                            it[3](v == "true" or v == "1")
                            n = n + 1
                        elseif type(cur) == "number" then
                            local nv = tonumber(v)
                            if nv then
                                it[3](math.floor(nv))
                                n = n + 1
                            end
                        else
                            it[3](v)
                            n = n + 1
                        end
                    elseif posmap[k] then
                        local a, b = v:match("^(-?%d+)%s*,%s*(-?%d+)$")
                        if a then
                            local t = posmap[k][2]()
                            t[1], t[2] = tonumber(a), tonumber(b)
                            n = n + 1
                        end
                    end
                end
            end
            fh:close()
            if DropDir ~= 1 then DropDir = -1 end
            CfgState.saved = CfgSerialize()
            CfgState.info = string.format("Config dimuat (%d nilai): %s", n, path)
            return true
        end
    end
    CfgState.info = "Config belum ada, dibuat dari setting default"
    return false
end

function CfgAutoSave()
    CfgState.frame = CfgState.frame + 1
    if CfgState.frame >= 60 then
        CfgState.frame = 0
        if CfgSerialize() ~= CfgState.saved then
            SaveConfig()
        end
    end
end

if not LoadConfig() then SaveConfig() end

--------------------------------------------------------------------
-- State menu & globals
--------------------------------------------------------------------
Running = false
BotAlive = false
Status = "Idle"
LogLines = {}
StartTime = 0
PendingAction = nil
LastStatusWebhookTick = 0

redPosX = {25, 5, 5, 25, 15, 14}
redPosY = {5, 25, 5, 25, 25, 3}
listFound = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}

red     = 0
yellow  = 1
green   = 2

currentRing = red
newRing     = false
itemFound   = false
lastFoundItem = ""
webhookPending = false

aliveGeiger = 0
totalFound = 0
foundAtSave = 0
LastSaveTick = 0
canDrop = true
breakLoop = false
st = "UNKNOWN"
playerName = "Unknown"

if not RAW_SLEEP then RAW_SLEEP = Sleep end
if not RAW_LTC then RAW_LTC = LogToConsole end

function LogToConsole(...)
    RAW_LTC(...)
    local a = ...
    if a ~= nil then
        local clean = tostring(a):gsub("`.", ""):gsub("%%", ""):gsub("\n", " "):gsub("^%s+", "")
        if #clean > 160 then clean = clean:sub(1, 160) .. "..." end
        if clean ~= "" then
            table.insert(LogLines, clean)
            while #LogLines > 12 do table.remove(LogLines, 1) end
        end
    end
end

function Sleep(ms)
    RAW_SLEEP(ms)
    if BotAlive then
        if not Running then error("GWK_STOP") end
    end
end

function ApplyModfly(on)
    pcall(ChangeValue, "[C] Modfly", on)
    pcall(ChangeValue, "[C] ModFly", on)
end

--[Nama fitur mengikuti tab Shortcut B'Internal, polanya sama seperti "[C] Modfly"]
function ApplyNoClipV2(on)
    pcall(ChangeValue, "[C] No clip v2", on)
end

function ApplyAntiPortal(on)
    pcall(ChangeValue, "[C] Anti portal", on)
end

--------------------------------------------------------------------
-- Utility
--------------------------------------------------------------------
local function sign(v)
    return (v > 0 and 1) or (v < 0 and -1) or 0
end

local function CurTile()
    local ok, pl = pcall(GetLocal)
    if ok and pl and pl.pos then
        return math.floor(pl.pos.x / 32), math.floor(pl.pos.y / 32), pl
    end
end

function InWorld()
    local ok, w = pcall(GetWorld)
    return ok and w ~= nil
end

function WorldIs(name)
    local ok, w = pcall(GetWorld)
    return ok and w ~= nil and w.name ~= nil and string.upper(w.name) == string.upper(name)
end

function clamp(val, minVal, maxVal)
    return math.max(minVal, math.min(val, maxVal))
end

function siz(str)
    str = tostring(str or "")
    str = str:gsub("Dr%.", "")
    str = str:gsub("``", ""):gsub("`.", ""):gsub("@", ""):gsub(" of Legend", "")
    str = str:gsub("%[BOOST%]", ""):gsub("%[ELITE%]", ""):gsub("`w", "")
    return str
end

function FTime(sec)
    sec = math.max(0, math.floor(sec or 0))
    local h = sec // 3600
    local m = (sec % 3600) // 60
    local d = sec % 60
    if h > 0 then
        return string.format("%dh %dm %ds", h, m, d)
    elseif m > 0 then
        return string.format("%dm %ds", m, d)
    end
    return string.format("%ds", d)
end

function ClockNow()
    if os and os.date then return os.date("%Y-%m-%d %H:%M:%S") end
    return "-"
end

function GetItemCount(id)
    for _, itm in pairs(GetInventory()) do
        if itm.id == id then
            return itm.amount
        end
    end
    return 0
end

function log(k)
    SendVariantList{[0] = "OnTextOverlay", [1] = k}
    LogToConsole(k)
end

--------------------------------------------------------------------
-- WEBHOOK MODULE
--------------------------------------------------------------------
local function JsonEscape(s)
    s = tostring(s or "")
    s = s:gsub("\\", "\\\\")
    s = s:gsub('"', '\\"')
    s = s:gsub("\n", "\\n")
    s = s:gsub("\r", "")
    return s
end

local function GetAccName()
    local ok, l = pcall(GetLocal)
    if ok and l and l.name then
        return (siz(l.name):match("%S+")) or l.name
    end
    return playerName or "Unknown"
end

local function GetCurWorld()
    local ok, w = pcall(GetWorld)
    if ok and w and w.name then return string.upper(w.name) end
    return st or "UNKNOWN"
end

local function GetBreakdownText()
    local names = {"Stuff", "Crystal Black", "Crystal Green", "Crystal Red", "Crystal White",
        "Chemical Haunted", "Chemical Radioactive", "Growtoken", "Battery", "D Battery", "Charger"}
    local lines = {}
    for i, name in ipairs(names) do
        if (listFound[i] or 0) > 0 then
            lines[#lines + 1] = name .. ": " .. listFound[i]
        end
    end
    if #lines == 0 then return "Belum ada item" end
    return table.concat(lines, "\n")
end

local function BuildStatusFields(inline)
    local acc = GetAccName()
    local wn = GetCurWorld()
    local geigerBP = 0
    local okI, n = pcall(GetItemCount, 2204)
    if okI then geigerBP = n end
    local uptimeStr = "-"
    if StartTime and StartTime > 0 then
        uptimeStr = FTime(os.time() - StartTime)
    end
    local fields = {
        {name = "👤 Account", value = acc, inline = inline},
        {name = "🌍 World", value = wn, inline = inline},
        {name = "🔋 Geiger BP", value = tostring(geigerBP), inline = true},
        {name = "📦 Total Item", value = tostring(totalFound or 0), inline = true},
        {name = "📥 Sejak Simpan", value = tostring(math.max(0, (totalFound or 0) - (foundAtSave or 0))), inline = true},
        {name = "⏱️ Uptime", value = uptimeStr, inline = true},
        {name = "📊 Breakdown", value = GetBreakdownText(), inline = false},
    }
    return fields
end

local function BuildManualPayload(title, color, fields, description, content)
    local parts = {}
    if content and content ~= "" then
        parts[#parts + 1] = '"content":"' .. JsonEscape(content) .. '"'
    end
    local embedParts = {}
    embedParts[#embedParts + 1] = '"title":"' .. JsonEscape(title) .. '"'
    embedParts[#embedParts + 1] = '"color":' .. tostring(math.floor(color or 3447003))
    if description and description ~= "" then
        embedParts[#embedParts + 1] = '"description":"' .. JsonEscape(description) .. '"'
    end
    local fieldArr = {}
    for _, f in ipairs(fields or {}) do
        fieldArr[#fieldArr + 1] = string.format(
            '{"name":"%s","value":"%s","inline":%s}',
            JsonEscape(f.name), JsonEscape(f.value), f.inline and "true" or "false"
        )
    end
    embedParts[#embedParts + 1] = '"fields":[' .. table.concat(fieldArr, ",") .. ']'
    embedParts[#embedParts + 1] = '"footer":{"text":"' ..
        JsonEscape((NotifyName or "GWK Geiger Bot") .. " • " .. ClockNow()) .. '"}'
    if ThumbnailUrl and ThumbnailUrl ~= "" then
        embedParts[#embedParts + 1] = '"thumbnail":{"url":"' .. JsonEscape(ThumbnailUrl) .. '"}'
    end
    parts[#parts + 1] = '"embeds":[{' .. table.concat(embedParts, ",") .. '}]'
    return "{" .. table.concat(parts, ",") .. "}"
end

local function CallMakeRequest(payload)
    if not WebHook or WebHook == "" then return false, "WebHook kosong" end
    local headers = {["Content-Type"] = "application/json"}
    local lastErr = "no API"
    local function check(ok, res)
        if not ok then lastErr = tostring(res); return false end
        if type(res) == "table" and res.error then lastErr = tostring(res.error); return false end
        if res == false then lastErr = "returned false"; return false end
        return true
    end
    if MakeRequest then
        local ok1, res1 = pcall(MakeRequest, WebHook, "POST", headers, payload)
        if check(ok1, res1) then return true end
        local ok2, res2 = pcall(MakeRequest, WebHook, headers, payload, {method = "POST", timeout = 15})
        if check(ok2, res2) then return true end
    end
    if MakeRequests then
        local ok3, res3 = pcall(MakeRequests, WebHook, "POST", headers, payload)
        if check(ok3, res3) then return true end
    end
    return false, lastErr
end

function SendEmbed(title, color, fields, description, quiet)
    if not WebHook or WebHook == "" then return false end
    local content = ""
    if DiscordID and DiscordID ~= "" then content = "<@" .. DiscordID .. ">" end
    local payload
    if json and type(json.encode) == "function" then
        local embed = {
            title = title,
            color = color or 3447003,
            fields = fields,
            footer = {text = (NotifyName or "GWK Geiger Bot") .. " • " .. ClockNow()},
        }
        if description and description ~= "" then embed.description = description end
        if ThumbnailUrl and ThumbnailUrl ~= "" then
            embed.thumbnail = {url = ThumbnailUrl}
        end
        local payloadTbl = {embeds = {embed}}
        if content ~= "" then payloadTbl.content = content end
        local ok, enc = pcall(json.encode, payloadTbl)
        if ok and type(enc) == "string" then payload = enc end
    end
    if not payload then
        payload = BuildManualPayload(title, color, fields, description, content)
    end
    local ok, err = CallMakeRequest(payload)
    if ok then
        if not quiet then LogToConsole("`2[GWK] Webhook terkirim: " .. tostring(title)) end
    else
        LogToConsole("`4[GWK] Webhook gagal (" .. tostring(err) .. "): " .. tostring(title))
    end
    return ok
end

function SendItemFoundWebhook()
    if not WebHook or WebHook == "" then return end
    local fields = BuildStatusFields(true)
    table.insert(fields, 1, {name = "✨ Item Ditemukan", value = lastFoundItem ~= "" and lastFoundItem or "-", inline = false})
    SendEmbed("🔍 Geiger Item Found!", 5763719, fields, nil, true)
end

function SendStartWebhook()
    if not WebhookNotifyStart then return end
    local fields = BuildStatusFields(true)
    table.insert(fields, 1, {name = "🚀 Status", value = "Bot baru saja START", inline = false})
    table.insert(fields, 2, {name = "🕒 Waktu Mulai", value = ClockNow(), inline = true})
    SendEmbed("🚀 Geiger Bot Started - " .. (NotifyName or "GWK") .. " " .. (NotifyVersion or ""), 3447003, fields)
end

function SendStopWebhook()
    if not WebhookNotifyStop then return end
    local fields = BuildStatusFields(true)
    table.insert(fields, 1, {name = "🛑 Status", value = "Bot berhenti", inline = false})
    SendEmbed("🛑 Geiger Bot Stopped - " .. (NotifyName or "GWK") .. " " .. (NotifyVersion or ""), 15548997, fields)
end

function SendSaveWebhook(reason)
    if not WebhookOnSave then return end
    local fields = BuildStatusFields(true)
    table.insert(fields, 1, {name = "💾 Alasan Simpan", value = tostring(reason or "Auto"), inline = false})
    SendEmbed("💾 Geiger Save / AFK", 16766720, fields)
end

function SendStatusWebhook()
    local fields = BuildStatusFields(true)
    SendEmbed("📊 Geiger Status Report", 3447003, fields)
end

function SendTestWebhook()
    if not WebHook or WebHook == "" then
        LogToConsole("`4[GWK] WebHook link kosong!")
        return
    end
    local fields = BuildStatusFields(true)
    table.insert(fields, 1, {name = "🧪 Test", value = "Pesan test dari menu ImGui", inline = false})
    SendEmbed("🧪 Test Webhook - " .. (NotifyName or "GWK"), 10181046, fields)
end

function FlushWebhook()
    if webhookPending then
        webhookPending = false
        if WebHook ~= nil and WebHook ~= "" then
            local ok, err = pcall(SendItemFoundWebhook)
            if not ok then
                LogToConsole("`4[GWK] Webhook error: " .. tostring(err))
            end
        end
    end
end

--------------------------------------------------------------------
-- Anti-Speedhack: TelePath
--------------------------------------------------------------------
function SendVar(var, netid)
    SendVariantList(var, netid)
end

function GoPath(t, s, v, x, y)
    if not InWorld() then return end
    SendPacketRaw(false, {type = t, state = s, value = v, px = x, py = y, x = x * 32, y = y * 32})
    if t == nil then
        local _, _, pl = CurTile()
        if pl then
            SendVar({[0] = "OnSetPos", [1] = {x = x * 32, y = y * 32}}, pl.netid)
        end
    end
end

local function gOgOPath(x, y)
    GoPath(3, 1, 0, x, y)
    GoPath(nil, nil, nil, x, y)
end

local function MoveHop(cx, cy, nx, ny)
    local dist = math.abs(nx - cx) + math.abs(ny - cy)
    gOgOPath(nx, ny)
    Sleep(math.floor(math.max(dist, 1) * AntiSpeedMsPerTile))
end

local function WaitReach(nx, ny)
    for _ = 1, 5 do
        if not InWorld() then
            return false
        end
        Sleep(DelayStepPath)
        local px, py = CurTile()
        if px == nx and py == ny then
            return true
        end
    end
    return false
end

function BeforeFinalHop()
    newRing = false
end

function TelePath(tx, ty)
    if not UseAntiSpeed then
        return FindPath(tx, ty)
    end
    if not InWorld() then
        return
    end
    tx, ty = math.floor(tx), math.floor(ty)
    local cx, cy = CurTile()
    if not cx then
        return FindPath(tx, ty)
    end
    if cx == tx and cy == ty then
        return
    end
    local steps, no_progress = 0, 0
    while (cx ~= tx or cy ~= ty) and InWorld() and steps < 1000 do
        steps = steps + 1
        local dx, dy = tx - cx, ty - cy
        local nx, ny = cx, cy
        if math.abs(dx) >= math.abs(dy) then
            nx = cx + sign(dx) * math.min(AntiSpeedMaxStep, math.abs(dx))
        else
            ny = cy + sign(dy) * math.min(AntiSpeedMaxStep, math.abs(dy))
        end
        if nx == tx and ny == ty then
            BeforeFinalHop()
        end
        MoveHop(cx, cy, nx, ny)
        if WaitReach(nx, ny) then
            cx, cy = nx, ny
            no_progress = 0
        else
            local done = false
            if nx ~= cx and cy ~= ty then
                local alt_ny = cy + sign(ty - cy) * math.min(AntiSpeedMaxStep, math.abs(ty - cy))
                MoveHop(cx, cy, cx, alt_ny)
                if WaitReach(cx, alt_ny) then
                    cy = alt_ny
                    done = true
                end
            end
            if done then
                no_progress = 0
            else
                no_progress = no_progress + 1
                LogToConsole(string.format("`e[GWK] TelePath no progress %d (to %d,%d)", no_progress, tx, ty))
                local px, py = CurTile()
                if px then
                    cx, cy = px, py
                end
            end
        end
        if no_progress >= 3 then
            LogToConsole("`4[GWK] TelePath stuck -> FindPath fallback")
            FindPath(tx, ty)
            return
        end
        Sleep(10)
    end
end

--------------------------------------------------------------------
-- Ring logic
--------------------------------------------------------------------
function warpTo(name)
    while not WorldIs(name) do
        SendPacket(2, "action|input\n|text|/warp " .. name .. "\n")
        Sleep(5000)
    end
end

--[Matikan radio: kirim /radio, kalau ternyata jadi enabled kirim sekali lagi]
RadioState = nil
NeedRadioCheck = false -- true setelah terdeteksi login ulang

AddHook("onvariant", "gwk_radio", function(var)
    if var[0] == "OnRequestWorldSelectMenu" then
        NeedRadioCheck = true
    end
    if var[0] == "OnConsoleMessage" then
        local msg = tostring(var[1]):gsub("`.", "")
        if msg:find("^%s*Welcome back") then
            NeedRadioCheck = true
        end
        if msg:find("Radio enabled, you now", 1, true) then
            RadioState = "enabled"
        elseif msg:find("Radio disabled, you now", 1, true) then
            RadioState = "disabled"
        end
    end
end)

local function ToggleRadio()
    RadioState = nil
    SendPacket(2, "action|input\n|text|/radio")
    local waited = 0
    while not RadioState and waited < 5000 do
        Sleep(100)
        waited = waited + 100
    end
    return RadioState
end

function RadioOff()
    if ToggleRadio() == "enabled" then
        Sleep(1000)
        ToggleRadio()
    end
    if RadioState ~= "disabled" then
        LogToConsole("`4[GWK] Radio belum bisa dipastikan mati, cek manual")
    end
end

function reconnect()
    if WorldIs(worldGeiger) then
        -- reconnect bisa langsung balik ke world tanpa sempat terlihat keluar
        if NeedRadioCheck then
            NeedRadioCheck = false
            Sleep(2000)
            RadioOff()
        end
        return
    end
    warpTo(worldGeiger)
    if NeedRadioCheck then
        NeedRadioCheck = false
        Sleep(2000)
        RadioOff()
    end
    if UseShadowPNB and ShadowOnReconnect then
        LogToConsole("`e[GWK] Keluar dari world Geiger -> deploy ulang shadow PNB")
        pcall(deployShadowPNB)
    end
end

function NudgeForRing()
    if not InWorld() or not WorldIs(worldGeiger) then
        return
    end
    local cx, cy = CurTile()
    if not cx then
        return
    end
    local nx = (cx < 29) and (cx + 1) or (cx - 1)
    TelePath(nx, cy)
    TelePath(cx, cy)
end

function renewRing()
    local waited = 0
    while newRing == false do
        FlushWebhook()
        reconnect()
        if itemFound == true then
            break
        end
        Sleep(500)
        waited = waited + 500
        if RingTimeout > 0 and waited >= RingTimeout then
            waited = 0
            LogToConsole("`e[GWK] Ring tidak datang " .. math.floor(RingTimeout / 1000) .. " dtk -> geser 1 tile")
            NudgeForRing()
        end
    end
    FlushWebhook()
    newRing = false
end

function foundYellow()
    local foundPosX = GetLocal().pos.x // 32
    local foundPosY = GetLocal().pos.y // 32
    local currentLoc = 2
    local isLeft = false
    local isUp = false

    while true do
        if breakLoop == true then
            if GetLocal().pos.y // 32 <= 15 then
                TelePath(GetLocal().pos.x // 32, clamp(GetLocal().pos.y // 32 + 15, 0, 29))
            else
                TelePath(GetLocal().pos.x // 32, clamp(GetLocal().pos.y // 32 + -15, 0, 29))
            end
            breakLoop = false
            return
        end
        if itemFound == true then return end
        TelePath(clamp(foundPosX + currentLoc, 0, 29), foundPosY)
        isLeft = false
        renewRing()
        if currentRing ~= yellow then break end
        TelePath(clamp(foundPosX + -currentLoc, 0, 29), foundPosY)
        isLeft = true
        renewRing()
        if currentRing ~= yellow then break end
        currentLoc = currentLoc + 2
    end
    if currentRing == red then
        if isLeft == false then
            TelePath(clamp(GetLocal().pos.x // 32 + -12, 0, 29), foundPosY)
            renewRing()
            if currentRing ~= green then
                if GetLocal().pos.y // 32 >= 20 then
                    TelePath(GetLocal().pos.x // 32, clamp(GetLocal().pos.y // 32 + -8, 0, 29))
                else
                    TelePath(GetLocal().pos.x // 32, clamp(GetLocal().pos.y // 32 + 8, 0, 29))
                end
                return
            end
        else
            TelePath(clamp(GetLocal().pos.x // 32 + 12, 0, 29), foundPosY)
            renewRing()
            if currentRing ~= green then
                if GetLocal().pos.y // 32 >= 20 then
                    TelePath(GetLocal().pos.x // 32, clamp(GetLocal().pos.y // 32 + -8, 0, 29))
                else
                    TelePath(GetLocal().pos.x // 32, clamp(GetLocal().pos.y // 32 + 8, 0, 29))
                end
                return
            end
        end
        Sleep(10000)
    elseif currentRing == green then
        if isLeft == false then
            TelePath(clamp(GetLocal().pos.x // 32 + 4, 0, 29), foundPosY)
        else
            TelePath(clamp(GetLocal().pos.x // 32 + -4, 0, 29), foundPosY)
        end
        Sleep(10000)
    end
    foundPosX = GetLocal().pos.x // 32
    foundPosY = GetLocal().pos.y // 32
    currentLoc = 1

    while true do
        if breakLoop == true then
            if GetLocal().pos.y // 32 <= 15 then
                TelePath(GetLocal().pos.x // 32, clamp(GetLocal().pos.y // 32 + 15, 0, 29))
            else
                TelePath(GetLocal().pos.x // 32, clamp(GetLocal().pos.y // 32 + -15, 0, 29))
            end
            breakLoop = false
            return
        end
        if itemFound == true then return end
        TelePath(foundPosX, clamp(foundPosY + currentLoc, 0, 29))
        isUp = false
        renewRing()
        if currentRing ~= green then break end
        TelePath(foundPosX, clamp(foundPosY + -currentLoc, 0, 29))
        isUp = true
        renewRing()
        if currentRing ~= green then break end
        currentLoc = currentLoc + 1
    end
    if currentRing == yellow then
        if isUp == false then
            TelePath(foundPosX, clamp(GetLocal().pos.y // 32 + -5, 0, 29))
        else
            TelePath(foundPosX, clamp(GetLocal().pos.y // 32 + 5, 0, 29))
        end
        Sleep(10000)
    end
end

function foundGreen()
    local foundPosX = GetLocal().pos.x // 32
    local foundPosY = GetLocal().pos.y // 32
    local currentLocX = 1
    local isLeft = false
    local isUp = false

    while true do
        if breakLoop == true then
            if GetLocal().pos.y // 32 <= 15 then
                TelePath(GetLocal().pos.x // 32, clamp(GetLocal().pos.y // 32 + 15, 0, 29))
            else
                TelePath(GetLocal().pos.x // 32, clamp(GetLocal().pos.y // 32 + -15, 0, 29))
            end
            breakLoop = false
            return
        end
        if itemFound == true then return end
        TelePath(clamp(foundPosX + currentLocX, 0, 29), foundPosY)
        isLeft = false
        renewRing()
        if currentRing ~= green then break end
        TelePath(clamp(foundPosX + -currentLocX, 0, 29), foundPosY)
        isLeft = true
        renewRing()
        if currentRing ~= green then break end
        currentLocX = currentLocX + 1
    end
    if currentRing == yellow then
        if isLeft == false then
            TelePath(clamp(GetLocal().pos.x // 32 + -5, 0, 29), foundPosY)
        else
            TelePath(clamp(GetLocal().pos.x // 32 + 5, 0, 29), foundPosY)
        end
        Sleep(10000)
    end
    foundPosX = GetLocal().pos.x // 32
    foundPosY = GetLocal().pos.y // 32
    local currentLocY = 1

    while true do
        if breakLoop == true then
            if GetLocal().pos.y // 32 <= 15 then
                TelePath(GetLocal().pos.x // 32, clamp(GetLocal().pos.y // 32 + 15, 0, 29))
            else
                TelePath(GetLocal().pos.x // 32, clamp(GetLocal().pos.y // 32 + -15, 0, 29))
            end
            breakLoop = false
            return
        end
        if itemFound == true then return end
        TelePath(foundPosX, clamp(foundPosY + currentLocY, 0, 29))
        isUp = false
        renewRing()
        if currentRing ~= green then break end
        TelePath(foundPosX, clamp(foundPosY + -currentLocY, 0, 29))
        isUp = true
        renewRing()
        if currentRing ~= green then break end
        currentLocY = currentLocY + 1
    end
    if currentRing == yellow then
        if isUp == false then
            TelePath(foundPosX, clamp(GetLocal().pos.y // 32 + -5, 0, 29))
        else
            TelePath(foundPosX, clamp(GetLocal().pos.y // 32 + 5, 0, 29))
        end
        Sleep(10000)
    end
end

function ringHook(packet)
    if not BotAlive then return end
    if packet.type == 17 then
        if packet.xspeed == 2.00 then
            log("`2Green...")
            currentRing = green
            newRing = true
        elseif packet.xspeed == 1.00 then
            log("`9Yellow...")
            currentRing = yellow
            newRing = true
        else
            log("`4Red...")
            currentRing = red
            newRing = true
        end
    end
end

function foundHook(varlist)
    if not BotAlive then return end
    if type(varlist) ~= "table" then return end
    local v0, v1 = varlist[0], varlist[1]
    if type(v0) ~= "string" then return end

    if v0:find("OnConsoleMessage") and type(v1) == "string" and v1:find("oGiven") then
        local itemName = nil
        if v1:find("Stuff") then
            listFound[1] = listFound[1] + 1
            totalFound = totalFound + 1
            itemName = "Stuff"
        elseif v1:find("Crystal") then
            if v1:find("Black") then
                listFound[2] = listFound[2] + 1
                totalFound = totalFound + 1
                itemName = "Crystal Black"
            elseif v1:find("Green") then
                listFound[3] = listFound[3] + 1
                totalFound = totalFound + 1
                itemName = "Crystal Green"
            elseif v1:find("Red") then
                listFound[4] = listFound[4] + 1
                totalFound = totalFound + 1
                itemName = "Crystal Red"
            elseif v1:find("White") then
                listFound[5] = listFound[5] + 1
                totalFound = totalFound + 1
                itemName = "Crystal White"
            end
        elseif v1:find("Haunted") then
            listFound[6] = listFound[6] + 1
            totalFound = totalFound + 1
            itemName = "Chemical Haunted"
        elseif v1:find("Radioactive") then
            listFound[7] = listFound[7] + 1
            totalFound = totalFound + 1
            itemName = "Chemical Radioactive"
        elseif v1:find("Growtoken") then
            listFound[8] = listFound[8] + 1
            totalFound = totalFound + 1
            itemName = "Growtoken"
        elseif v1:find("`w1 Battery") then
            listFound[9] = listFound[9] + 1
            totalFound = totalFound + 1
            itemName = "Battery"
        elseif v1:find("D Battery") then
            listFound[10] = listFound[10] + 1
            totalFound = totalFound + 1
            itemName = "D Battery"
        elseif v1:find("Charger") then
            listFound[11] = listFound[11] + 1
            totalFound = totalFound + 1
            itemName = "Charger"
        end
        if itemName then
            lastFoundItem = itemName
            webhookPending = true
        end
        log(string.format([[
Item Found : %d
Stuff : %d
Crystal Black : %d
Crystal Green : %d
Crystal Red : %d
Crystal White : %d
Chemical Haunted : %d
Chemical Radioactive : %d
Growtoken : %d
Battery : %d
D Battery : %d
Geiger Charger : %d
]], totalFound, listFound[1], listFound[2], listFound[3], listFound[4], listFound[5], listFound[6], listFound[7], listFound[8], listFound[9], listFound[10], listFound[11]))
        itemFound = true
    end

    if v0:find("OnTextOverlay") and type(v1) == "string" and v1:find("You can't drop") then
        canDrop = false
    end
end

RemoveHook("lah")
RemoveHook("haha")
AddHook("onvariant", "lah", foundHook)
AddHook("onprocesstankupdatepacket", "haha", ringHook)

--------------------------------------------------------------------
-- Drop berdasarkan Background
--------------------------------------------------------------------
IdsItemDrop = {[2242] = true, [2244] = true, [2246] = true, [2248] = true, [2250] = true, [3306] = true, [1962] = true, [2206] = true, [1482] = true}
-- Catatan: ID 8274 (Black) dan 8272 (White) sengaja tidak masuk daftar trash
IdsItemTrash = {[1498] = true, [1500] = true, [2804] = true, [2806] = true, [15250] = true}

function IsItemDrop(id) return IdsItemDrop[id] == true end
function IsItemTrash(id) return IdsItemTrash[id] == true end
function IsDeadDrop(id) return id == 2286 end

function Face(dir, x, y)
    SendPacketRaw(false, {state = dir < 0 and 48 or 32, x = x * 32, y = y * 32})
end

--[NEW dari Boolua: auto-trash junk items di MainStep (tidak perlu ke world save)]
function TrashJunkItems()
    if not UseItemTrash then return end
    if TrashThreshold <= 0 then return end
    if not InWorld() then return end
    for id in pairs(IdsItemTrash) do
        local cnt = GetItemCount(id)
        if cnt >= TrashThreshold then
            LogToConsole("`9[GWK] Auto trash id " .. tostring(id) .. " (" .. cnt .. " pcs)")
            SendPacket(2, "action|dialog_return\ndialog_name|trash\nitem_trash|" .. id .. "|\nitem_count|" .. cnt .. "\n")
            Sleep(300)
        end
    end
end

--[NEW dari Boolua: cek 6 LuckySpot sebelum chase redPos]
function GetLucky()
    if not UseLuckySpot then return false end
    if not InWorld() or not WorldIs(worldGeiger) then return false end
    if not LuckySpots then return false end
    for i, tile in ipairs(LuckySpots) do
        if itemFound or currentRing == green then return true end
        LogToConsole("`9[GWK] LuckySpot " .. i .. "/" .. #LuckySpots .. " (" .. tile[1] .. "," .. tile[2] .. ")")
        TelePath(tile[1], tile[2])
        renewRing()
        if itemFound or currentRing == green then return true end
    end
    -- tidak ada green di semua spot: anggap red supaya lanjut chase redPos
    currentRing = red
    return false
end

function BuildSlots(bgID)
    local okw, w = pcall(GetWorld)
    local width = (okw and w and w.width) or 30
    local height = (okw and w and w.height) or 30
    local slots = {}
    for y = 0, height - 1 do
        for x = 0, width - 1 do
            local t = GetTile(x, y)
            if t and t.bg == bgID and t.fg == 0 then
                table.insert(slots, {x = x, y = y})
            end
        end
    end
    return slots
end

function ObjectMap()
    local m = {}
    for _, o in pairs(GetObjectList()) do
        local k = math.floor(o.pos.x / 32) .. "," .. math.floor(o.pos.y / 32)
        m[k] = (m[k] or 0) + 1
    end
    return m
end

function NextDropSlot(slots, used, anchor)
    local objs = ObjectMap()
    local best, bestd
    for _, sl in ipairs(slots) do
        local k = sl.x .. "," .. sl.y
        if not used[k] and not objs[k] then
            local d = math.abs(sl.x - anchor[1]) + math.abs(sl.y - anchor[2])
            if not best or d < bestd then
                best, bestd = sl, d
            end
        end
    end
    return best
end

function GoToDropSlot(slot)
    for _, d in ipairs({DropDir, -DropDir}) do
        local sx, sy = slot.x - d, slot.y
        local ok, walk = pcall(CheckPath, sx, sy)
        if (not ok) or walk then
            TelePath(sx, sy)
            local px, py = CurTile()
            if px == sx and py == sy then
                DropDir = d
                Face(d, sx, sy)
                Sleep(300)
                return true
            end
        end
    end
    return false
end

function DropSession(label, shouldDrop, shouldTrash, bgID)
    if not bgID or bgID == 0 then
        LogToConsole("`4[GWK] " .. label .. " Drop BG belum diisi (0) -> drop dilewati. Isi ID background di tab Drop")
        return false
    end
    local slots = BuildSlots(bgID)
    LogToConsole("`9[GWK] " .. label .. " tile drop kandidat (bg " .. bgID .. "): " .. #slots)
    local used, curSlot = {}, nil

    local loop = true
    while loop do
        if breakLoop == true then
            local px, py = CurTile()
            if (py or 0) <= 15 then
                TelePath(px or 0, clamp((py or 0) + 15, 0, 29))
            else
                TelePath(px or 0, clamp((py or 0) - 15, 0, 29))
            end
            breakLoop = false
            return true
        end
        loop = false

        local ready = true
        if not curSlot then
            --[Titik acuan = posisi karakter sekarang, jadi tile kosong terdekat dipilih dulu]
            local ax, ay = CurTile()
            curSlot = NextDropSlot(slots, used, {ax or 0, ay or 0})
            if not curSlot then
                LogToConsole("`4[GWK] " .. label .. " tidak ada tile drop kosong lagi")
                return false
            end
            if not GoToDropSlot(curSlot) then
                used[curSlot.x .. "," .. curSlot.y] = true
                curSlot = nil
                ready = false
                loop = true
            else
                LogToConsole(string.format("`2[GWK] %s drop ke tile %d,%d", label, curSlot.x, curSlot.y))
            end
        end

        if ready then
            for _, cur in pairs(GetInventory()) do
                if shouldDrop(cur.id) then
                    loop = true
                    canDrop = true
                    Sleep(500)
                    SendPacket(2, "action|dialog_return\ndialog_name|drop\nitem_drop|" .. cur.id .. "|\nitem_count|" .. cur.amount .. "\n")
                    Sleep(500)
                    if canDrop == false then
                        used[curSlot.x .. "," .. curSlot.y] = true
                        curSlot = nil
                        break
                    end
                elseif shouldTrash and shouldTrash(cur.id) then
                    SendPacket(2, "action|dialog_return\ndialog_name|trash\nitem_trash|" .. cur.id .. "|\nitem_count|" .. cur.amount .. "\n")
                    Sleep(500)
                end
            end
        end
    end
    return false
end

function SaveDue()
    if SaveEveryItems > 0 and math.max(0, totalFound - foundAtSave) >= SaveEveryItems then
        return true
    end
    if SaveEveryMinutes > 0 and GetTick() - LastSaveTick >= SaveEveryMinutes * 60000 then
        return true
    end
    return false
end

function fullAFK(reason)
    if WebhookOnSave and WebHook ~= "" then
        pcall(SendSaveWebhook, reason or "Auto")
    end
    foundAtSave = totalFound
    LastSaveTick = GetTick()
    warpTo(worldSave)
    Sleep(1500)
    if DropSession("ITEM", IsItemDrop, IsItemTrash, ItemDropBG) then return end
    if DropSession("DEAD", IsDeadDrop, nil, DeadDropBG) then return end
    if UseShadowPNB and ShadowOnFullAFK then
        deployShadowPNB()
    else
        warpTo(worldGeiger)
    end
end

--------------------------------------------------------------------
-- Shadow Farm PNB
--------------------------------------------------------------------
function deployShadowPNB()
    if not worldPNB or worldPNB == "" then
        LogToConsole("`4[GWK] worldPNB belum diisi")
        return
    end
    LogToConsole("`9[GWK] Deploy shadow PNB di " .. worldPNB .. " tile " .. pnbPos[1] .. "," .. pnbPos[2])
    warpTo(worldPNB)
    Sleep(2000)
    TelePath(pnbPos[1], pnbPos[2])
    Sleep(1000)
    SendPacket(2, "action|dialog_return\ndialog_name|shadowfarm\nbuttonClicked|deploy")
    Sleep(3000)
    warpTo(worldGeiger)
end

--------------------------------------------------------------------
-- Auto Buy Geiger
--------------------------------------------------------------------
function BuyGeiger()
    local have = GetItemCount(2204)
    local stuck = 0
    LogToConsole("`9[GWK] Geiger " .. have .. " < " .. BuyGeigerBelow .. " -> beli sampai " .. MaxBuyGeiger)
    while have < MaxBuyGeiger and stuck < 3 do
        SendPacket(2, "action|buy\nitem|buy_geigercounter")
        Sleep(BuyDelay)
        local now = GetItemCount(2204)
        if now > have then
            stuck = 0
        else
            stuck = stuck + 1
        end
        have = now
    end
    if stuck >= 3 then
        LogToConsole("`4[GWK] Beli Geiger berhenti (jumlah tidak bertambah, cek gems/stok). Geiger sekarang: " .. have)
    else
        LogToConsole("`2[GWK] Geiger sekarang: " .. have)
    end
end

function TakeGeiger()
    LogToConsole("`9[GWK] Ambil alive Geiger di " .. worldSave)
    warpTo(worldSave)
    Sleep(1500)
    for _, o in pairs(GetObjectList()) do
        if GetItemCount(2204) >= BuyGeigerBelow then break end
        if o.id == 2204 then
            local x, y = math.floor(o.pos.x / 32), math.floor(o.pos.y / 32)
            local t = GetTile(x, y)
            if TakeGeigerBG == 0 or (t and t.bg == TakeGeigerBG) then
                local before = GetItemCount(2204)
                TelePath(x, y)
                Sleep(1000)
                local px, py = CurTile()
                if px == x and py == y and GetItemCount(2204) == before then
                    SendPacketRaw(false, {type = 11, value = o.oid, x = o.pos.x, y = o.pos.y})
                    Sleep(1000)
                end
            end
        end
    end
    LogToConsole("`2[GWK] Geiger sekarang: " .. GetItemCount(2204))
    warpTo(worldGeiger)
    Sleep(1500)
    newRing = false
    currentRing = red
end

--[Isi ulang: ambil dari world save dulu, kalau masih kurang baru beli]
function EnsureGeiger()
    if GetItemCount(2204) >= BuyGeigerBelow then return end
    if UseTakeGeiger then TakeGeiger() end
    if AutoBuyGeiger and GetItemCount(2204) < BuyGeigerBelow then
        BuyGeiger()
    end
    aliveGeiger = GetItemCount(2204)
    if UseTakeGeiger and aliveGeiger == 0 then
        LogToConsole("`4[GWK] Alive Geiger habis / tidak terambil, bot berhenti")
        Running = false
        error("GWK_STOP")
    end
end

function MainStep()
    EnsureGeiger()
    FlushWebhook()
    if WebHook ~= "" and WebhookInterval and WebhookInterval > 0 then
        if GetTick() - (LastStatusWebhookTick or 0) >= WebhookInterval * 60000 then
            LastStatusWebhookTick = GetTick()
            pcall(SendStatusWebhook)
        end
    end
    if breakLoop == true then
        if GetLocal().pos.y // 32 <= 15 then
            TelePath(GetLocal().pos.x // 32, clamp(GetLocal().pos.y // 32 + 15, 0, 29))
        else
            TelePath(GetLocal().pos.x // 32, clamp(GetLocal().pos.y // 32 + -15, 0, 29))
        end
        breakLoop = false
    end

    -- NEW: Trash junk items jika UseItemTrash = true
    TrashJunkItems()

    -- NEW: LuckySpot pre-check (kalau UseLuckySpot = true)
    if UseLuckySpot then
        GetLucky()
    end

    -- Normal redPos chase (hanya kalau belum dapat signal dari LuckySpot)
    if currentRing == red then
        for i in pairs(redPosX) do
            if itemFound == true then
                currentRing = red
                break
            end
            if currentRing ~= red then break end
            TelePath(redPosX[i], redPosY[i])
            renewRing()
        end
    end
    if currentRing == yellow then
        foundYellow()
    elseif currentRing == green then
        foundGreen()
    end
    itemFound = false
    aliveGeiger = aliveGeiger - 1
    EnsureGeiger()
    if SaveDue() then
        local reason = "Auto"
        if SaveEveryItems > 0 and math.max(0, totalFound - foundAtSave) >= SaveEveryItems then
            reason = "Item (" .. math.max(0, totalFound - foundAtSave) .. "/" .. SaveEveryItems .. ")"
        elseif SaveEveryMinutes > 0 and GetTick() - LastSaveTick >= SaveEveryMinutes * 60000 then
            reason = "Waktu (" .. SaveEveryMinutes .. "m)"
        end
        fullAFK(reason)
        aliveGeiger = GetItemCount(2204)
    end
end

function RunPending()
    local a = PendingAction
    PendingAction = nil
    if a == "buy" then
        BuyGeiger()
        aliveGeiger = GetItemCount(2204)
    elseif a == "shadow" then
        deployShadowPNB()
    elseif a == "save" then
        fullAFK("Manual")
        aliveGeiger = GetItemCount(2204)
    end
end

function MainLoop()
    if UseShadowPNB then
        local okS, errS = pcall(deployShadowPNB)
        if not okS and not tostring(errS):find("GWK_STOP") then
            LogToConsole("`4[GWK] deploy shadow error: " .. tostring(errS))
        end
    end
    while Running do
        local ok, err = pcall(function()
            RunPending()
            MainStep()
        end)
        if not Running then break end
        if not ok then
            if tostring(err):find("GWK_STOP") then break end
            LogToConsole("`4[GWK] error: " .. tostring(err))
            Sleep(3000)
            pcall(reconnect)
        end
    end
end

function Init()
    local okW, w = pcall(GetWorld)
    local okL, l = pcall(GetLocal)
    if not (okW and w and okL and l) then
        error("Masuk ke world dulu, baru tekan START")
    end
    st = string.upper(w.name or "UNKNOWN")
    playerName = (l.name and siz(l.name):match("%S+")) or "Unknown"
    aliveGeiger = GetItemCount(2204)
    newRing = false
    itemFound = false
    currentRing = red
    breakLoop = false
    webhookPending = false
    PendingAction = nil
    foundAtSave = totalFound
    LastSaveTick = GetTick()
    LastStatusWebhookTick = GetTick()
    StartTime = os.time()
    if UseModfly then ApplyModfly(true) end
    if UseNoClipV2 then ApplyNoClipV2(true) end
    if UseAntiPortal then ApplyAntiPortal(true) end
    RadioOff()
    NeedRadioCheck = false
    LogToConsole("`2[GWK] Mulai di world " .. st .. " | Geiger: " .. aliveGeiger .. " | Trash: " .. tostring(UseItemTrash) .. " | LuckySpot: " .. tostring(UseLuckySpot))
    if WebhookNotifyStart and WebHook ~= "" then
        pcall(SendStartWebhook)
    end
end

function BotMain()
    BotAlive = true
    Running = true
    Status = "Inisialisasi..."
    local ok, err = pcall(function()
        Init()
        Status = "Berjalan"
        MainLoop()
    end)
    if ok or tostring(err):find("GWK_STOP") then
        Status = "Dihentikan"
    else
        LogToConsole("`4[GWK] Error: " .. tostring(err))
        Status = "Error: " .. tostring(err)
    end
    Running = false
    BotAlive = false
    if WebhookNotifyStop and WebHook ~= "" then
        pcall(SendStopWebhook)
    end
end

--------------------------------------------------------------------
-- Menu ImGui (B'INTERNAL)
--------------------------------------------------------------------
local function CB(label, v)
    local changed, nv = ImGui.Checkbox(label, v and true or false)
    if changed then return nv end
    return v
end

local function IN(label, v, step)
    ImGui.SetNextItemWidth(150)
    local changed, nv = ImGui.InputInt(label, math.floor(v), step or 1, (step or 1) * 10)
    if changed then return nv end
    return v
end

local function TX(label, v)
    ImGui.SetNextItemWidth(230)
    local changed, nv = ImGui.InputText(label, tostring(v or ""), 0)
    if changed then return nv end
    return v
end

local ItemNames = {"Stuff", "Crystal Black", "Crystal Green", "Crystal Red", "Crystal White",
    "Chemical Haunted", "Chemical Radioactive", "Growtoken", "Battery", "D Battery", "Charger"}
local RingNames = {[0] = "Red", [1] = "Yellow", [2] = "Green"}
local DirNames = {"Kiri", "Kanan"}
local geigerBP, lastBPPoll = 0, 0

local function UIRender(delta)
    CfgAutoSave()
    ImGui.SetNextWindowPos(ImVec2(30, 60), ImGui.Cond.FirstUseEver)
    ImGui.SetNextWindowSize(ImVec2(440, 640), ImGui.Cond.FirstUseEver)
    local visible = ImGui.Begin("GEIGER RINUCCOMMUNITY")
    if visible then
        local color = Running and ImVec4(0.3, 1, 0.3, 1) or ImVec4(1, 0.65, 0.2, 1)
        ImGui.TextColored(color, "Status: " .. tostring(Status))
        local okW, w = pcall(GetWorld)
        local wn = (okW and w and w.name) and string.upper(w.name) or "-"
        if GetTick() - lastBPPoll > 1000 then
            lastBPPoll = GetTick()
            local okI, n = pcall(GetItemCount, 2204)
            if okI then geigerBP = n end
        end
        ImGui.Text("World: " .. wn)
        ImGui.Text("Ring: " .. tostring(RingNames[currentRing] or "-") .. "   Ping: " .. tostring(GetPing() or 0))
        ImGui.Text("Geiger BP: " .. tostring(geigerBP) .. "   Counter: " .. tostring(aliveGeiger or 0))
        ImGui.Text("Item: " .. tostring(totalFound or 0) .. "   (+" .. math.max(0, (totalFound or 0) - (foundAtSave or 0)) .. " stlh save)")
        if Running and StartTime and StartTime > 0 then
            ImGui.Text("Uptime: " .. FTime(os.time() - StartTime))
        end
        if not Running then
            ImGui.BeginDisabled(BotAlive)
            if ImGui.Button("START", ImVec2(120, 38)) then
                SaveConfig()
                BotAlive = true
                Running = true
                RunThread(BotMain)
            end
            ImGui.EndDisabled()
        else
            if ImGui.Button("STOP", ImVec2(120, 38)) then
                Running = false
                Status = "Menghentikan..."
            end
        end
        ImGui.Separator()
        if ImGui.BeginTabBar("gwk_tabs") then
            if ImGui.BeginTabItem("Main") then
                for i, name in ipairs(ItemNames) do
                    if (listFound[i] or 0) > 0 then
                        ImGui.Text(name .. " : " .. listFound[i])
                    end
                end
                if ImGui.Button("Break sekarang", ImVec2(150, 0)) then
                    breakLoop = true
                end
                ImGui.SameLine()
                if ImGui.Button("Reset hitungan", ImVec2(150, 0)) then
                    for i = 1, #listFound do
                        listFound[i] = 0
                    end
                    totalFound = 0
                    foundAtSave = 0
                end
                ImGui.Separator()
                ImGui.Text("Aksi langsung (saat bot jalan)")
                ImGui.BeginDisabled(not Running)
                if ImGui.Button("Beli Geiger", ImVec2(120, 0)) then PendingAction = "buy" end
                ImGui.SameLine()
                if ImGui.Button("Simpan item", ImVec2(120, 0)) then PendingAction = "save" end
                ImGui.SameLine()
                if ImGui.Button("Deploy shadow", ImVec2(120, 0)) then PendingAction = "shadow" end
                ImGui.EndDisabled()
                ImGui.EndTabItem()
            end
            if ImGui.BeginTabItem("World") then
                worldGeiger = TX("World Geiger", worldGeiger)
                worldSave = TX("World Save", worldSave)
                ImGui.Separator()
                SaveEveryItems = math.max(0, IN("Simpan item tiap N item (0 = off)", SaveEveryItems))
                SaveEveryMinutes = math.max(0, IN("Simpan item tiap N menit (0 = off)", SaveEveryMinutes))
                ImGui.EndTabItem()
            end
            if ImGui.BeginTabItem("Drop") then
                ImGui.SeparatorText("World Save / Drop")
                ItemDropBG = math.max(0, IN("Item Drop BG ID", ItemDropBG))
                DeadDropBG = math.max(0, IN("Dead Drop BG ID", DeadDropBG))
                local dch, dnew = ImGui.Combo("Arah hadap drop", DropDir < 0 and 0 or 1, DirNames, #DirNames)
                if dch then
                    DropDir = dnew == 0 and -1 or 1
                end
                ImGui.SeparatorText("Take Alive Geiger")
                UseTakeGeiger = CB("Ambil Geiger dari World Save", UseTakeGeiger)
                TakeGeigerBG = math.max(0, IN("Take Geiger BG (0 = semua)", TakeGeigerBG))
                ImGui.TextWrapped("Jalan kalau Geiger kurang dari batas di tab Shadow/Buy.")
                ImGui.Separator()
                ImGui.TextWrapped("Drop di tile kosong ber-background ID di atas, dimulai dari yang terdekat dengan posisi karakter. ID 0 = drop dilewati.")
                ImGui.SeparatorText("Auto Trash Junk (dari Boolua)")
                UseItemTrash = CB("Aktifkan auto-trash junk", UseItemTrash)
                TrashThreshold = math.max(1, IN("Trash saat jumlah >= N", TrashThreshold))
                ImGui.TextWrapped("Junk: Purple/Orange/Green/Blue Stuff + Battery. Trash jalan di MainStep tanpa perlu ke world save.")
                ImGui.SeparatorText("LuckySpot")
                UseLuckySpot = CB("Cek " .. #LuckySpots .. " LuckySpot dulu sebelum redPos", UseLuckySpot)
                local pts = {}
                for _, p in ipairs(LuckySpots) do pts[#pts + 1] = "(" .. p[1] .. "," .. p[2] .. ")" end
                ImGui.TextWrapped("Titik: " .. table.concat(pts, " "))
                ImGui.EndTabItem()
            end
            if ImGui.BeginTabItem("Shadow/Buy") then
                ImGui.Text("Shadow Farm PNB")
                UseShadowPNB = CB("Aktifkan Shadow PNB", UseShadowPNB)
                worldPNB = TX("World PNB", worldPNB)
                pnbPos[1] = IN("PNB X", pnbPos[1])
                pnbPos[2] = IN("PNB Y", pnbPos[2])
                ShadowOnFullAFK = CB("Deploy ulang tiap fullAFK", ShadowOnFullAFK)
                ShadowOnReconnect = CB("Deploy ulang saat reconnect", ShadowOnReconnect)
                ImGui.Separator()
                ImGui.Text("Auto Buy Geiger")
                AutoBuyGeiger = CB("Aktifkan Auto Buy", AutoBuyGeiger)
                BuyGeigerBelow = math.max(0, IN("Beli kalau Geiger kurang dari", BuyGeigerBelow))
                MaxBuyGeiger = math.max(1, IN("Maks Geiger setelah beli", MaxBuyGeiger))
                BuyDelay = math.max(100, IN("Delay beli (ms)", BuyDelay, 100))
                ImGui.EndTabItem()
            end
            if ImGui.BeginTabItem("Speed") then
                UseAntiSpeed = CB("Anti-Speedhack (TelePath bertahap)", UseAntiSpeed)
                AntiSpeedMsPerTile = math.max(10, IN("ms per tile", AntiSpeedMsPerTile, 10))
                AntiSpeedMaxStep = math.max(1, IN("Max tile per hop", AntiSpeedMaxStep))
                DelayStepPath = math.max(10, IN("Delay cek posisi (ms)", DelayStepPath, 10))
                RingTimeout = math.max(0, IN("Timeout ring (ms, 0 = off)", RingTimeout, 1000))
                local nc = CB("No clip v2", UseNoClipV2)
                if nc ~= UseNoClipV2 then
                    UseNoClipV2 = nc
                    if Running then ApplyNoClipV2(nc) end
                end
                local ap = CB("Anti portal", UseAntiPortal)
                if ap ~= UseAntiPortal then
                    UseAntiPortal = ap
                    if Running then ApplyAntiPortal(ap) end
                end
                local m = CB("Modfly", UseModfly)
                if m ~= UseModfly then
                    UseModfly = m
                    if Running then ApplyModfly(m) end
                end
                ImGui.TextWrapped("Kena kick / rubberband: naikkan ms per tile (100-140) dan turunkan max tile per hop ke 1.")
                ImGui.EndTabItem()
            end
            if ImGui.BeginTabItem("Webhook") then
                WebHook = TX("Link Webhook", WebHook)
                DiscordID = TX("Discord ID (ping)", DiscordID)
                NotifyName = TX("Nama Bot (footer)", NotifyName)
                NotifyVersion = TX("Versi", NotifyVersion)
                ThumbnailUrl = TX("Thumbnail URL (opsional)", ThumbnailUrl)
                ImGui.Separator()
                WebhookNotifyStart = CB("Notif START", WebhookNotifyStart)
                WebhookNotifyStop = CB("Notif STOP + ringkasan", WebhookNotifyStop)
                WebhookOnSave = CB("Ringkasan saat simpan item (fullAFK)", WebhookOnSave)
                WebhookInterval = math.max(0, IN("Laporan status tiap N menit (0=off)", WebhookInterval))
                ImGui.Separator()
                if ImGui.Button("Test Webhook", ImVec2(150, 0)) then
                    if RunThread then
                        RunThread(function() pcall(SendTestWebhook) end)
                    else
                        pcall(SendTestWebhook)
                    end
                end
                ImGui.TextDisabled("Kosongkan link untuk mematikan webhook")
                ImGui.EndTabItem()
            end
            if ImGui.BeginTabItem("Config") then
                ImGui.TextWrapped((CfgState.info:gsub("%%", "%%%%")))
                ImGui.Separator()
                if ImGui.Button("Simpan Config sekarang", ImVec2(220, 0)) then
                    SaveConfig()
                end
                ImGui.BeginDisabled(Running)
                if ImGui.Button("Muat ulang dari file", ImVec2(220, 0)) then
                    LoadConfig()
                end
                ImGui.EndDisabled()
                ImGui.Separator()
                ImGui.TextDisabled("Lokasi file:")
                for _, p in ipairs(getSavePaths(CONFIG_NAME)) do
                    ImGui.TextWrapped(((" - " .. p):gsub("%%", "%%%%")))
                end
                ImGui.TextDisabled("Perubahan di menu tersimpan otomatis.")
                ImGui.EndTabItem()
            end
            ImGui.EndTabBar()
        end
        ImGui.Separator()
        ImGui.Text("Log")
        for _, line in ipairs(LogLines) do
            ImGui.TextWrapped(line)
        end
    end
    ImGui.End()
end

RemoveHook("gwk_ui")
AddHook("draw", "gwk_ui", UIRender)
LogToConsole("`2[GWK v10] Menu siap. Fitur baru: Auto Trash Junk + LuckySpot")
end
-- ===== AKHIR AUTO GEIGER =====


-- ===== SCRIPT BAWAAN: CZG PTHT (isi asli, tidak diubah) =====
local function runPTHT()
function TextOverlay(arg1)
    SendVariantList({[0] = "OnTextOverlay", [1] = arg1})
end

EmojiID = {
    pog = "1585193294697070633",
    player = "1585263501264552046",
    globe = "1585152265134669915",
    gems = "1585263472374063166",
    pogtree = "1585263298952036422",
    uws = "1585200314821255168",
    magplant = "1585263425897111705",
    antidote = "1585263250281599067",
    songpeypon = "1585263227267457034",
    clover = "1585263167473189015",
    jamer = "1585263362214727701",
    arroz = "1585189025449386107",
}

function Emo(arg1, arg2)
    local value3
    value3 = EmojiID[arg1]
    if (value3 and (value3 ~= "")) then
        return ("<:" .. (((((arg1 == "player") and "penjudi") or ((arg1 == "pogtree") and "seed")) or arg1) .. (":" .. (value3 .. ">"))))
    end
    return arg2
end

function Log(arg1)
    LogToConsole(("`9[CZG PTHT]`1 " .. (tostring(arg1))))
end

local lastMessages = {}
function LogOnce(key, message)
    if lastMessages[key] ~= message then
        lastMessages[key] = message
        Log(message)
    end
end

function ResetLogOnce(key)
    lastMessages[key] = nil
end
local lastTimes = {}
function LogEvery(key, interval, message)
    local now = os and os.time() or 0
    if now - (lastTimes[key] or - 999999) >= interval then
        lastTimes[key] = now
        Log(message)
    end
end

local function pick(arg1, arg2)
    if (arg1 ~= nil) then
        return arg1
    end
    return arg2
end

function Safe(arg1, arg2, ...)
    local value3, value4
    value3, value4 = pcall(arg2, ...)
    if (not value3) then
        Log(("`4" .. ((tostring(arg1)) .. (" error: " .. (tostring(value4))))))
        pcall(TextOverlay, ("`4" .. ((tostring(arg1)) .. " error, check console")))
    end
    return value3
end

function SafeChange(arg1, arg2)
    local value3
    value3 = pcall(ChangeValue, arg1, arg2)
    if (not value3) then
        Log(("`4ChangeValue failed: " .. (tostring(arg1))))
    end
end

function SafeFPS(arg1)
    if ((type(SetFPSLimit)) == "function") then
        SetFPSLimit(arg1)
        Log(("FPS limit set to " .. (tostring(arg1))))
        goto step44
    end
    TextOverlay("`4SetFPSLimit is not available in this Bothax version")
    ::step44::
end

function MyTile()
    local value1
    value1 = GetLocal()
    if ((not value1) or (not value1.pos)) then
        return nil, nil
    end
    return (math.floor((value1.pos.x / 32))), math.floor((value1.pos.y / 32))
end

function GetGems()
    local value1, value2
    value1, value2 = pcall(function()
        local innervalue1, innervalue2
        innervalue1 = (GetPlayerInfo or GetPlayerItems)
        innervalue2 = (innervalue1 and (innervalue1()))
        return ((innervalue2 and innervalue2.gems) or 0)
    end)
    return ((value1 and (tonumber(value2))) or 0)
end

local function SafeItemId(arg1)
    local value2, value3
    value2, value3 = pcall(GetItemInfo, arg1)
    if ((value2 and value3) and value3.id) then
        return value3.id
    end
    return nil
end

function InWorld()
    return ((GetWorld()) ~= nil)
end

function Online()
    local value1, value2, value3, value4
    value1, value2 = pcall(GetWorld)
    if ((not value1) or (value2 == nil)) then
        return false
    end
    value3, value4 = pcall(GetLocal)
    return (value3 and (value4 ~= nil))
end

function SafeTile(arg1, arg2)
    local value3, value4
    if ((GetWorld()) == nil) then
        return nil
    end
    value3, value4 = pcall(GetTile, arg1, arg2)
    if value3 then
        return value4
    end
    return nil
end

function SafeRaw(arg1)
    if (not (Online())) then
        return false
    end
    return pcall(SendPacketRaw, false, arg1)
end

function SafeSend(arg1, arg2)
    if (not (Online())) then
        return false
    end
    return pcall(SendPacket, arg1, arg2)
end

function SleepStop(arg1)
    local value2, value3
    value2 = arg1
    ::step10::
    if ((value2 > 0) and ScriptRunning) then
        value3 = (((value2 > 250) and 250) or value2)
        Sleep(value3)
        value2 = (value2 - value3)
        goto step10
    end
end

local itemNames = {}
function GetItemNameById(itemId)
    itemId = tonumber(itemId)
    if not itemId or itemId <= 0 then
        return "N/A"
    end
    if itemNames[itemId] then
        return itemNames[itemId]
    end
    local ok, item = pcall(GetItemInfo, itemId)
    if ok and item and item.name and tostring(item.name) ~= '' then
        itemNames[itemId] = tostring(item.name)
        return itemNames[itemId]
    end
    return "N/A"
end

function UpdateTreeID()
    local seedId = SafeItemId("Pot O' Gems Seed")
    if seedId then
        SeedID = seedId
        PotSeedID = seedId
        Log("Tree ID updated to " .. tostring(seedId) .. " (" .. GetItemNameById(seedId) .. ")")
        TextOverlay("`2Tree ID updated: " .. tostring(seedId))
    else
        Log("`4Could not find item 'Pot O' Gems Seed'. Tree ID not changed.")
        TextOverlay("`4Pot O' Gems Seed not found")
    end
end
PotSeedID = SafeItemId("Pot O' Gems Seed") or 0
ConsumeLucky = ConsumeLucky == nil and false or ConsumeLucky
Android = Android == nil and false or Android
Windows = Windows == nil and false or Windows
SeedID = SeedID or PotSeedID
BackgroundID = BackgroundID or 298
StartCount = StartCount or 0
TotalPTHT = TotalPTHT or 3000
PlantY = PlantY or 0
DelayPath = DelayPath or 700
DelayLongPath = DelayLongPath or 150
MaxRadius = MaxRadius or 10
DelayPlant = DelayPlant or 100
DelayHarvest = DelayHarvest or 250
UseMRAY = UseMRAY == nil and true or UseMRAY
UseUWS = UseUWS == nil and false or UseUWS
DelayUWS = DelayUWS or 10500
TakeUWS = TakeUWS == nil and false or TakeUWS
UseVending = UseVending == nil and false or UseVending
VendingX = VendingX or 0
VendingY = VendingY or 0
DelayTake = DelayTake or 1000
AutoRespawn = AutoRespawn == nil and false or AutoRespawn
PointX = PointX or 0
PointY = PointY or 0
MissTree = MissTree or 500
MirrorPlant = MirrorPlant == nil and false or MirrorPlant
Radio = Radio == nil and false or Radio
AutoRemote = AutoRemote == nil and false or AutoRemote
Lonely = Lonely == nil and false or Lonely
AutoBuyCheats = AutoBuyCheats == nil and true or AutoBuyCheats
AntiLag = AntiLag == nil and false or AntiLag
BypassLogin = false
WebhookPTHT = WebhookPTHT == nil and true or WebhookPTHT
WebhookReconnect = WebhookReconnect == nil and false or WebhookReconnect
WebhookUrl = WebhookUrl or ""
WebhookAPIVersion = WebhookAPIVersion or nil
File = File or "CZG-PTHT.bin"
Nick = Nick or "Unknown"
WorldName = WorldName or "Unknown"
StartTime = StartTime or (os and os.time() or 0)
Now = Now or 1
Mag = Mag or {}
RunToken = RunToken or 0
DelayEntering = DelayEntering or 8000
MagplantIsEmpty = MagplantIsEmpty or 0
Kicked = Kicked or 0
SprayUWS = SprayUWS or 0
PTHT = PTHT or 0
TakeUWSRetryAt = TakeUWSRetryAt or 0

local function MakeRequestLegacy(arg1, arg2, arg3)
    local value4, value5
    value4, value5 = pcall(MakeRequest, arg1, "POST", {["Content-Type"] = "application/json"}, arg2, arg3)
    if (not value4) then
        return false, value5
    end
    if ((type(value5)) == "table") then
        LogToConsole(("`9[CZG PTHT] Balasan webhook: " .. (tostring((((value5.status or value5.status_code) or value5.code) or value5.error)))))
    end
    return true
end

local function MakeRequestNew(arg1, arg2, arg3)
    local value4, value5, value6
    value4 = math.max(1, math.ceil((((tonumber(arg3)) or 5000) / 1000)))
    value5, value6 = pcall(MakeRequest, arg1, {["Content-Type"] = "application/json"}, arg2, {method = "POST", timeout = value4, follow = true})
    if (not value5) then
        return false, value6
    end
    if ((type(value6)) == "table") then
        LogToConsole(("`9[CZG PTHT] Balasan webhook: " .. (tostring((((value6.status or value6.status_code) or value6.code) or value6.error)))))
    end
    return true
end

function SendWebhook(url, payload, timeout)
    if not url or url == "" then
        return
    end
    local requestTimeout = timeout or WebhookTimeout or 5000
    RunThread(function()
        local order
        if WebhookAPIVersion == "new" then
            order = {
                "new",
                "legacy"
            }
        else
            order = {
                "legacy",
                "new"
            }
        end
        local last_err = nil
        for _, ver in ipairs(order) do
            local fn = (ver == "new") and MakeRequestNew or MakeRequestLegacy
            local ok, err = fn(url, payload, requestTimeout)
            if ok then
                if WebhookAPIVersion ~= ver then
                    WebhookAPIVersion = ver
                    Log("Webhook API detected: " .. ver)
                end
                return
            end
            last_err = err
            Log("Webhook API " .. ver .. " failed, trying fallback... (" .. tostring(err) .. ")")
        end
        Log("Webhook request failed (legacy & new): " .. tostring(last_err))
    end)
end

function FTime(arg1)
    if (arg1 == nil) then
        return "0 second"
    end
    arg1 = ((tonumber(arg1)) or 0)
    days = math.floor((arg1 / 86400))
    hours = math.floor(((arg1 % 86400) / 3600))
    minutes = math.floor(((arg1 % 3600) / 60))
    seconds = math.floor((arg1 % 60))
    if (days > 0) then
        return string.format("%sd %sh %sm %ss", days, hours, minutes, seconds)
    end
    if (hours > 0) then
        return string.format("%sh %sm %ss", hours, minutes, seconds)
    end
    if (minutes > 0) then
        return string.format("%sm %ss", minutes, seconds)
    end
    if (seconds >= 0) then
        return string.format("%ss", seconds)
    end
end

function inv(arg1)
    local temp0, temp1, temp2, temp3, temp4, value2, value3, value4
    value2 = ((GetInventory()) or {})
    temp0, temp1, temp2 = pairs(value2)
    ::step34::
    temp3, temp4 = temp0(temp1, temp2)
    if temp3 == nil then goto step71 end
    temp2 = temp3
    value3 = temp3
    value4 = temp4
    if (value4.id == arg1) then
        return value4.amount
    end
    goto step34
    ::step71::
    return 0
end

function wrenchMe()
    local value1
    value1 = GetLocal()
    if (not value1) then
        return
    end
    SendPacket(2, ("action|wrench\n|netid|" .. value1.netid))
end

local savedVariants = {}
local lastUid = nil
local reconnecting = false
function bypass(targetWorld)
    if reconnecting then
        return
    end
    reconnecting = true
    local ok, err = pcall(function()
        local uid = lastUid
        if not uid or not savedVariants[uid] then
            LogToConsole("Bypass aborted: no UID")
            return
        end
        Log("Attempting Bypass Login...")
        local v = savedVariants[uid]
        SendVariantList(v)
        SleepStop(15000)
        SendPacket(3, "action|join_request\nname|" .. tostring(targetWorld or WorldName) .. "\ninvitedWorld|0")
        for i = 1, 16 do
            Sleep(500)
            if GetWorld() ~= nil then
                break
            end
        end
    end)
    if not ok then
        Log("bypass err: " .. tostring(err))
    end
    reconnecting = false
    TryingBypass = false
    isBypass = false
end

function login(uid)
    if not ScriptRunning then
        return
    end
    if savedVariants[uid] then
        SendVariantList(savedVariants[uid])
        SleepStop(15000)
        Log("Back To `0" .. WorldName)
        SendPacket(3, "action|join_request\nname|" .. WorldName .. "|\ninvitedWorld|0")
        Sleep(8000)
        if not logged then
            lastUid = uid
        end
        if GetWorld() ~= nil then
            Log("Successfully Join World")
            isBypass = false
            TryingBypass = false
            return
        end
    else
        LogToConsole("Error: UID not found - " .. uid)
    end
end

function BypassHook(variant)
    local ok, err = pcall(function()
        if variant[0] == "OnSendToServer" then
            local uid = tostring(variant[3])
            savedVariants[uid] = variant
            if type(variant[4]) == "string" then
                lastUid = uid
            end
        elseif variant[0] == "OnConsoleMessage" and type(variant[1]) == "string" and variant[1]:find("`oLogging") then
            lastUid = nil
        end
    end)
    if not ok then
        Log("bypass hook err: " .. tostring(err))
    end
end

function BypassReady()
    if not BypassLogin then
        return true
    end
    if next(savedVariants) == nil then
        Log("`4Bypass Login is enabled but Account not found! Set it up first: GUI > General Settings > click 'Setting Now', log in again, then press Start.")
        TextOverlay("`4Account not found! Click Setting Now first, then Start.")
        return false
    end
    return true
end

local nextSettingTime = 0
function SettingNow()
    local now = os and os.time() or 0
    if now < nextSettingTime then
        TextOverlay("`9Setting Now is already running, please wait...")
        return
    end
    if ScriptRunning and not BypassLogin then
        TextOverlay("`4Enable Bypass Login or stop the script first.")
        return
    end
    nextSettingTime = now + 15
    RunThread(function()
        local ok, err = pcall(function()
            Log("`9Setting Now: disconnecting...")
            TextOverlay("`9Disconnecting... please log in again to register your account.")
            SendPacket(3, "action|quit")
            Log("Setting Now: sent 'action|quit'")
            for i = 1, 8 do
                Sleep(500)
                if GetWorld() == nil then
                    break
                end
            end
            if GetWorld() == nil then
                Log("`2Setting Now: disconnected. Log in again and your account will appear in the list.")
                TextOverlay("`2Disconnected! Log in again to register your account.")
            else
                Log("`4Setting Now: still in the world. Please log out manually, then log in again.")
                TextOverlay("`4Auto disconnect failed. Please log out manually, then log in again.")
            end
        end)
        if not ok then
            Log("`4Setting Now error: " .. tostring(err))
        end
        nextSettingTime = 0
    end)
end

function ReinstallOnvariant()
    pcall(RemoveHook, "onvariant")
    AddHook("onvariant", "onvariant", onvariant)
end

function DetectPlatform()
    local value1, value2, value3, value4
    value1, value2 = false, false
    pcall(function()
        local innertemp0
        innertemp0 = package.config
        if ((package and ((type(package.config)) == "string")) and ((innertemp0.sub(innertemp0, 1, 1)) == "\\")) then
            value1 = true
        end
    end)
    pcall(function()
        if (os and os.getenv) then
            if (((os.getenv("LOCALAPPDATA")) or (os.getenv("USERPROFILE"))) or ((os.getenv("OS")) == "Windows_NT")) then
                value1 = true
            end
            if ((os.getenv("ANDROID_ROOT")) or (os.getenv("ANDROID_DATA"))) then
                value2 = true
            end
        end
    end)
    pcall(function()
        local innertemp0, innervalue1
        if (io and io.open) then
            innervalue1 = io.open("/storage/emulated/0", "r")
            if innervalue1 then
                innertemp0 = innervalue1
                innertemp0.close(innertemp0)
                value2 = true
            end
        end
    end)
    if ((not value1) and (not value2)) then
        value3 = ((type(GetPlayerInfo)) == "function")
        value4 = ((type(GetPlayerItems)) == "function")
        if (value3 and (not value4)) then
            value1 = true
        end
        if (value4 and (not value3)) then
            value2 = true
        end
    end
    if (value1 and (not value2)) then
        return "windows"
    end
    if (value2 and (not value1)) then
        return "android"
    end
    return nil
end

function EnsurePlatform(arg1)
    local value2, value3, value4, value5, value6
    value2 = ((Android and true) or false)
    value3 = ((Windows and true) or false)
    value4 = DetectPlatform()
    value5 = (value2 == value3)
    value6 = (((arg1 and (not value5)) and (value4 ~= nil)) and ((value4 == "android") ~= value2))
    if (value5 or value6) then
        if (value4 == "android") then
            Android, Windows = true, false
            goto step171
        end
        if (value4 == "windows") then
            Android, Windows = false, true
            goto step171
        end
        TextOverlay("`4Platform not detected. Tick Android OR Windows.")
        Log("`4Platform could not be detected automatically. Please tick Android OR Windows manually.")
        do return false end
        ::step171::
        Log(("Platform detected: `2" .. (value4 .. "`1 (checkbox adjusted automatically)")))
        TextOverlay(("`2Platform detected: " .. value4))
    end
    return true
end

local function handleVariant(variant)
    local eventName = variant[0]
    local text1 = type(variant[1]) == "string" and variant[1] or ""
    local text2 = type(variant[2]) == "string" and variant[2] or ""
    if eventName == "OnSendToServer" then
        local uid = tostring(variant[3])
        savedVariants[uid] = variant
        if variant[4] and type(variant[4]) == "string" then
            lastUid = uid
        end
    elseif eventName == "OnConsoleMessage" and text1:find("`oLogging") then
        lastUid = nil
    end
    if GetWorld() == nil then
        return false
    end
    if text1:find("backpack slots.") then
        if text1:find("Ghost in the shell") then
            Ghost = false
        else
            Ghost = true
        end
        if text1:find("Lucky!") then
            clover = false
        else
            clover = true
        end
        if text1:find("Cheater") then
            cheat = false
        else
            cheat = true
        end
        LogEvery("status", 20, ("Buff status: Ghost=%s, Lucky=%s, Cheater=%s"):format(Ghost and "OFF" or "ON", clover and "OFF" or "ON", cheat and "OFF" or "ON"))
        return eventName == "OnDialogRequest" and ScriptRunning == true
    elseif(eventName == "OnConsoleMessage" and text1:find("boringness.")) or cheat then
        LogEvery("buycheat", 30, "Cheat expired, buying cheats...")
        SendPacket(2, "action|dialog_return\ndialog_name|buycheat\ndialog_name|cheats\nbuttonClicked|1\n")
        cheat = false
        pendingcheat = true
    elseif eventName == "OnConsoleMessage" and text1:find("Cheater") then
        SendPacket(2, "action|dialog_return\ndialog_name|cheats\ncheck_gems|1\ncheck_autoremote|" .. CheckRemote .. "\ncheck_lonely|" .. CheckLonely .. '')
    elseif eventName == "OnTalkBubble" and text2:find("The MAGPLANT 5000 is empty") then
        MagplantIsEmpty = (MagplantIsEmpty or 0) + 6
    elseif eventName == "OnTalkBubble" and text2:find("You received a MAGPLANT 5000 Remote") then
        Log(("Remote received from Magplant #%d"):format(Now))
        ResetLogOnce("takeremote")
        GetRemoteIs = true
    elseif eventName == "OnDialogRequest" and RemoteEmpty then
        if text1:find("Seed") then
            if text1:find("ACTIVE") then
                TakeRemote = true
            end
        else
            Log(("Magplant #%d has no seeds, skipping."):format(Now))
            Now = Now < #Mag and Now + 1 or 1
        end
        if text1:find("DISABLED") then
            Log(("Magplant #%d is disabled, skipping."):format(Now))
            Now = Now < #Mag and Now + 1 or 1
        end
        if text1:find("The machine is disabled.") then
            Log(("Magplant #%d is disabled, skipping."):format(Now))
            Now = Now < #Mag and Now + 1 or 1
        end
    elseif eventName == "OnConsoleMessage" and text1:find("for cheating of type:") then
        if text1:find(Nick, 1, true) then
            PauseAfterKick = true
            Kicked = (Kicked or 0) + 1
            Log("`4Kicked for cheating (speedhack). Count: " .. tostring(Kicked))
            if Kicked >= 2 then
                Kicked = 0
                Log("`4Warning! You always get speedhack, please set DelayPlant to higher")
            end
        end
    end
    return false
end

function onvariant(variant)
    local ok, result = pcall(handleVariant, variant)
    if not ok then
        Log("`4onvariant error: " .. tostring(result))
        return false
    end
    return result
end

function DoConsume()
    local temp0, temp1, temp2, temp3, temp4, value1, value2, value3, value4, value5
    if (not (Online())) then
        return
    end
    value1, value2 = MyTile()
    if (not value1) then
        return
    end
    value3 = {[1] = 528, [2] = 1056}
    temp0, temp1, temp2 = pairs(value3)
    ::step74::
    temp3, temp4 = temp0(temp1, temp2)
    if temp3 == nil then goto step147 end
    temp2 = temp3
    value4 = temp3
    value5 = temp4
    SafeRaw({type = 3, value = value5, px = value1, py = value2, x = (value1 * 32), y = (value2 * 32)})
    Sleep(500)
    goto step74
    ::step147::
    Log(string.format("Auto Consume! On Position X : `2%d, `1Y : `2%d", value1, value2))
end

function CheckConsume()
    local value1, value2
    if clover then
        value1, value2 = MyTile()
        if (not value1) then
            return
        end
        Log("Lucky buff expired, consuming Clover / Songpyeon...")
        FindPath(value1, value2, 520)
        Sleep(500)
        DoConsume()
    end
end

UWS = pcall(inv) and inv(12600) or 0
ConsumableID = {
    12600,
    12600
}
ghost = true

function AutoTakeConsumables()
local temp0, temp1, temp2, temp3, temp4, temp5, temp6, temp7, temp8, temp9,
          value1, value2, value3, value4, value5, value6
    if (((os and (os.time())) or 0) < (TakeUWSRetryAt or 0)) then
        return
    end
    temp0, temp1, temp2 = ipairs(ConsumableID)
    ::step52::
    temp3, temp4 = temp0(temp1, temp2)
    if temp3 == nil then goto step646 end
    temp2 = temp3
    value1 = temp3
    value2 = temp4
    if ((inv(value2)) < 1) then
        value3 = 0
        Log("UWS is out, going to get more...")
        ::step96::
        value3 = (value3 + 1)
        if ((not (InWorld())) or (not ScriptRunning)) then
            return
        end
        value4 = false
        if UseVending then
            Log(("Buying UWS from vending at X: " .. ((tostring(VendingX)) .. (", Y: " .. (tostring(VendingY))))))
            TelePath(VendingX, VendingY)
            SafeRaw({type = 3, value = 32, px = VendingX, py = VendingY, x = (VendingX * 32), y = (VendingY * 32)})
            Sleep(200)
            SafeSend(2, ("action|dialog_return\ndialog_name|vend_edit\nx|" .. (VendingX .. ("|\ny|" .. (VendingY .. "|\nbuttonClicked|pullstock\n\n")))))
            Sleep(500)
            SafeSend(2, ("action|dialog_return\ndialog_name|vend_buyconfirm|\nx|" .. (VendingX .. ("|\ny|" .. (VendingY .. "|\nbuyamount|250|\n")))))
            if ((inv(value2)) > 0) then
                Log(("`2Successfully Take UWS!... ID=" .. value2))
                value4 = true
            end
            Sleep(DelayTake)
            goto step580
            goto step545
        end
        temp5, temp6, temp7 = pairs(((GetObjectList()) or {}))
        ::step343::
        temp8, temp9 = temp5(temp6, temp7)
        if temp8 == nil then goto step545 end
        temp7 = temp8
        value5 = temp8
        value6 = temp9
        if (value6.id == value2) then
            Log("Found UWS on the floor, picking it up...")
            Sleep(1000)
            SafeSend(2, "action|respawn\n")
            Sleep(DelayEntering)
            TelePath((math.floor((value6.pos.x / 32))), math.floor((value6.pos.y / 32)))
            Sleep(DelayTake)
            if ghost then
                SafeSend(2, "action|input\n|text|/ghost")
                ghost = false
            end
            Sleep(DelayTake)
            if ((inv(value2)) > 0) then
                Log(("`2Successfully Take UWS!... ID=" .. value2))
                value4 = true
            end
            if (not ghost) then
                SafeSend(2, "action|input\n|text|/ghost")
                ghost = true
            end
            Sleep(DelayTake)
            goto step545
        end
        goto step343
        ::step545::
        if (not value4) then
            Sleep(1000)
        end
        if not ((((inv(value2)) >= 1) or (value3 >= 15))) then goto step96 end
        ::step580::
        if (((inv(value2)) < 1) and (not UseVending)) then
            Log(("`4Could not find UWS after " .. (value3 .. " attempts. Will retry in 5 minutes.")))
            TakeUWSRetryAt = (((os and (os.time())) or 0) + 300)
        end
    end
    goto step52
    ::step646::
end

function GetFarm()
    local temp0, temp1, temp2, temp3, temp4, temp5, temp6, temp7, value1, value2, value3, value4, value5, value6, value7
    value1 = {}
    temp0 = ((MirrorPlant and PlantX) or 0)
    temp1 = ((MirrorPlant and 0) or PlantX)
    temp2 = ((MirrorPlant and (- 10)) or 10)
    temp0 = temp0 + 0
    temp1 = temp1 + 0
    temp2 = temp2 + 0
    if not ((temp2 > 0 and temp0 <= temp1) or (temp2 <= 0 and temp0 >= temp1)) then goto step266 end
    temp3 = temp0
    ::step61::
    value2 = temp3
    temp4 = ((MirrorPlant and StartY) or PlantY)
    temp5 = ((MirrorPlant and PlantY) or StartY)
    temp6 = ((MirrorPlant and 2) or (- 2))
    temp4 = temp4 + 0
    temp5 = temp5 + 0
    temp6 = temp6 + 0
    if not ((temp6 > 0 and temp4 <= temp5) or (temp6 <= 0 and temp4 >= temp5)) then goto step263 end
    temp7 = temp4
    ::step119::
    value3 = temp7
    value4 = SafeTile(value2, value3)
    value5 = SafeTile(value2, (value3 + 1))
    value6 = ((value4 and value4.fg) or (- 1))
    value7 = ((value5 and value5.fg) or (- 1))
    if ((0 ~= value7) and ((value6 == SeedID) or (0 == value6))) then
        table.insert(value1, {x = value2, y = value3})
    end
    temp4 = temp4 + temp6
    if (temp6 > 0 and temp4 <= temp5) or (temp6 <= 0 and temp4 >= temp5) then
        temp7 = temp4
        goto step119
    end
    ::step263::
    temp0 = temp0 + temp2
    if (temp2 > 0 and temp0 <= temp1) or (temp2 <= 0 and temp0 >= temp1) then
        temp3 = temp0
        goto step61
    end
    ::step266::
    return value1
end

function GetTree(arg1)
local temp0, temp1, temp2, temp3, temp4, temp5, temp6, temp7, temp8, temp9,
          value2, value3, value4, value5, value6, value7, value8, value9, value10
    if arg1 then
        TotalTree = 0
        temp0, temp1, temp2 = pairs((FarmTiles or {}))
        ::step33::
        temp3, temp4 = temp0(temp1, temp2)
        if temp3 == nil then goto step166 end
        temp2 = temp3
        value2 = temp3
        value3 = temp4
        value4 = SafeTile(value3.x, value3.y)
        value5 = ((value4 and value4.fg) or (- 1))
        value6 = ((((value5 == SeedID) and value4.extra) and value4.extra.progress) or (- 1))
        if ((value5 == SeedID) and (1 == value6)) then
            TotalTree = (TotalTree + 1)
        end
        goto step33
        ::step166::
        return TotalTree
    end
    TotalLand = 0
    temp5, temp6, temp7 = pairs((FarmTiles or {}))
    ::step200::
    temp8, temp9 = temp5(temp6, temp7)
    if temp8 == nil then goto step284 end
    temp7 = temp8
    value7 = temp8
    value8 = temp9
    value9 = SafeTile(value8.x, value8.y)
    value10 = ((value9 and value9.fg) or (- 1))
    if (0 == value10) then
        TotalLand = (TotalLand + 1)
    end
    goto step200
    ::step284::
    do return TotalLand end
    ::step288::
end

function GetHarvest()
local temp0, temp1, temp2, temp3, temp4, temp5, temp6, temp7, temp8, temp9,
          temp10, temp11, value1, value2, value3, value4, value5, value6, value7, value8
    value1 = {}
    temp0 = ((MirrorPlant and PlantX) or 0)
    temp1 = ((MirrorPlant and 0) or PlantX)
    temp2 = ((MirrorPlant and (- PlantFar)) or PlantFar)
    temp0 = temp0 + 0
    temp1 = temp1 + 0
    temp2 = temp2 + 0
    if not ((temp2 > 0 and temp0 <= temp1) or (temp2 <= 0 and temp0 >= temp1)) then goto step290 end
    temp3 = temp0
    ::step61::
    value2 = temp3
    temp4 = 1
    temp5 = 2
    temp6 = 1
    temp4 = temp4 + 0
    temp5 = temp5 + 0
    temp6 = temp6 + 0
    if not ((temp6 > 0 and temp4 <= temp5) or (temp6 <= 0 and temp4 >= temp5)) then goto step287 end
    temp7 = temp4
    ::step82::
    value3 = temp7
    temp8 = ((MirrorPlant and StartY) or PlantY)
    temp9 = ((MirrorPlant and PlantY) or StartY)
    temp10 = ((MirrorPlant and 2) or (- 2))
    temp8 = temp8 + 0
    temp9 = temp9 + 0
    temp10 = temp10 + 0
    if not ((temp10 > 0 and temp8 <= temp9) or (temp10 <= 0 and temp8 >= temp9)) then goto step284 end
    temp11 = temp8
    ::step140::
    value4 = temp11
    value5 = SafeTile(value2, value4)
    value6 = SafeTile(value2, (value4 + 1))
    value7 = ((value5 and value5.fg) or (- 1))
    value8 = ((value6 and value6.fg) or (- 1))
    if ((0 ~= value8) and ((value7 == SeedID) or (0 == value7))) then
        table.insert(value1, {x = value2, y = value4})
    end
    temp8 = temp8 + temp10
    if (temp10 > 0 and temp8 <= temp9) or (temp10 <= 0 and temp8 >= temp9) then
        temp11 = temp8
        goto step140
    end
    ::step284::
    temp4 = temp4 + temp6
    if (temp6 > 0 and temp4 <= temp5) or (temp6 <= 0 and temp4 >= temp5) then
        temp7 = temp4
        goto step82
    end
    ::step287::
    temp0 = temp0 + temp2
    if (temp2 > 0 and temp0 <= temp1) or (temp2 <= 0 and temp0 >= temp1) then
        temp3 = temp0
        goto step61
    end
    ::step290::
    return value1
end

function GetVertical()
local temp0, temp1, temp2, temp3, temp4, temp5, temp6, temp7, temp8, temp9,
          temp10, temp11, value1, value2, value3, value4, value5, value6, value7, value8
    value1 = {}
    temp0 = ((MirrorPlant and PlantX) or 0)
    temp1 = ((MirrorPlant and 0) or PlantX)
    temp2 = ((MirrorPlant and (- PlantFar)) or PlantFar)
    temp0 = temp0 + 0
    temp1 = temp1 + 0
    temp2 = temp2 + 0
    if not ((temp2 > 0 and temp0 <= temp1) or (temp2 <= 0 and temp0 >= temp1)) then goto step290 end
    temp3 = temp0
    ::step61::
    value2 = temp3
    temp4 = 1
    temp5 = 2
    temp6 = 1
    temp4 = temp4 + 0
    temp5 = temp5 + 0
    temp6 = temp6 + 0
    if not ((temp6 > 0 and temp4 <= temp5) or (temp6 <= 0 and temp4 >= temp5)) then goto step287 end
    temp7 = temp4
    ::step82::
    value3 = temp7
    temp8 = ((MirrorPlant and StartY) or PlantY)
    temp9 = ((MirrorPlant and PlantY) or StartY)
    temp10 = ((MirrorPlant and 2) or (- 2))
    temp8 = temp8 + 0
    temp9 = temp9 + 0
    temp10 = temp10 + 0
    if not ((temp10 > 0 and temp8 <= temp9) or (temp10 <= 0 and temp8 >= temp9)) then goto step284 end
    temp11 = temp8
    ::step140::
    value4 = temp11
    value5 = SafeTile(value2, value4)
    value6 = SafeTile(value2, (value4 + 1))
    value7 = ((value5 and value5.fg) or (- 1))
    value8 = ((value6 and value6.fg) or (- 1))
    if ((0 ~= value8) and ((value7 == SeedID) or (0 == value7))) then
        table.insert(value1, {x = value2, y = value4})
    end
    temp8 = temp8 + temp10
    if (temp10 > 0 and temp8 <= temp9) or (temp10 <= 0 and temp8 >= temp9) then
        temp11 = temp8
        goto step140
    end
    ::step284::
    temp4 = temp4 + temp6
    if (temp6 > 0 and temp4 <= temp5) or (temp6 <= 0 and temp4 >= temp5) then
        temp7 = temp4
        goto step82
    end
    ::step287::
    temp0 = temp0 + temp2
    if (temp2 > 0 and temp0 <= temp1) or (temp2 <= 0 and temp0 >= temp1) then
        temp3 = temp0
        goto step61
    end
    ::step290::
    return value1
end

function GetMag(arg1, arg2)
    local temp0, temp1, temp2, temp3, temp4, temp5, temp6, temp7, value3, value4, value5, value6
    value3 = {}
    temp0 = 0
    temp1 = arg2
    temp2 = 1
    temp0 = temp0 + 0
    temp1 = temp1 + 0
    temp2 = temp2 + 0
    if not ((temp2 > 0 and temp0 <= temp1) or (temp2 <= 0 and temp0 >= temp1)) then goto step126 end
    temp3 = temp0
    ::step24::
    value4 = temp3
    temp4 = 0
    temp5 = arg1
    temp6 = 1
    temp4 = temp4 + 0
    temp5 = temp5 + 0
    temp6 = temp6 + 0
    if not ((temp6 > 0 and temp4 <= temp5) or (temp6 <= 0 and temp4 >= temp5)) then goto step123 end
    temp7 = temp4
    ::step45::
    value5 = temp7
    value6 = GetTile(value5, value4)
    if ((value6 and (value6.fg == 5638)) and (value6.bg == BackgroundID)) then
        table.insert(value3, {x = value5, y = value4})
    end
    temp4 = temp4 + temp6
    if (temp6 > 0 and temp4 <= temp5) or (temp6 <= 0 and temp4 >= temp5) then
        temp7 = temp4
        goto step45
    end
    ::step123::
    temp0 = temp0 + temp2
    if (temp2 > 0 and temp0 <= temp1) or (temp2 <= 0 and temp0 >= temp1) then
        temp3 = temp0
        goto step24
    end
    ::step126::
    return value3
end

PlantFar = UseMRAY and 10 or 1
StartY = 0 == PlantY % 2 and 0 or 1

function ActiveLag()
    if AntiLag then
        SafeChange("[C] No render name", true)
        SafeChange("[C] No render particle", true)
        SafeChange("[C] No render shadow", true)
        SafeChange("[C] No render world", true)
        SafeChange("[C] No render object", true)
        goto step97
    end
    SafeChange("[C] No render name", false)
    SafeChange("[C] No render particle", false)
    SafeChange("[C] No render shadow", false)
    SafeChange("[C] No render world", false)
    SafeChange("[C] No render object", false)
    ::step97::
end

if GetWorld() ~= nil then
    pcall(function()
        if GetTile(209, 0) then
            Mag = GetMag(209, 209)
        elseif GetTile(199, 0) then
            Mag = GetMag(199, 199)
        elseif GetTile(149, 0) then
            Mag = GetMag(149, 149)
        elseif GetTile(99, 0) then
            Mag = GetMag(99, 59)
        elseif GetTile(29, 0) then
            Mag = GetMag(29, 29)
        end
    end)
end

function WorldReady()
    local temp0, temp1, temp2, temp3, temp4, temp5, temp6, value1, value2, value3
    if (not (Online())) then
        return false
    end
    value1 = GetWorld()
    temp0 = (tostring((value1.name or "")))
    temp1 = (tostring(WorldName))
    if ((not value1) or ((temp0.upper(temp0)) ~= (temp1.upper(temp1)))) then
        return false
    end
    if ((not FarmTiles) or ((next(FarmTiles)) == nil)) then
        return false
    end
    temp2, temp3, temp4 = pairs(FarmTiles)
    ::step130::
    temp5, temp6 = temp2(temp3, temp4)
    if temp5 == nil then goto step173 end
    temp4 = temp5
    value2 = temp5
    value3 = temp6
    if ((SafeTile(value3.x, value3.y)) == nil) then
        return false
    end
    goto step130
    ::step173::
    return true
end

function CountSeedTiles()
    local temp0, temp1, temp2, temp3, temp4, value1, value2, value3, value4
    value1 = 0
    temp0, temp1, temp2 = pairs((FarmTiles or {}))
    ::step31::
    temp3, temp4 = temp0(temp1, temp2)
    if temp3 == nil then goto step99 end
    temp2 = temp3
    value2 = temp3
    value3 = temp4
    value4 = SafeTile(value3.x, value3.y)
    if (value4 and (value4.fg == SeedID)) then
        value1 = (value1 + 1)
    end
    goto step31
    ::step99::
    return value1
end

function Scanning()
local temp0, temp1, temp2, temp3, temp4, temp5, temp6, temp7, temp8, temp9,
          temp10, temp11, value1, value2, value3, value4, value5, value6, value7, value8,
          value9, value10
    if ((not ScriptRunning) or (not (WorldReady()))) then
        return
    end
    if Plant then
        Plant = false
        CheckLand = GetTree(false)
        MissTreeE = (MissTree / 10)
        if (CheckLand <= MissTreeE) then
            if UseUWS then
                SprayUWS = (SprayUWS + 1)
                UWSTerpakai = ((UWSTerpakai or 0) + 1)
                temp0 = "Planting finished (empty tiles left: %d). Using UWS #%d..."
                Log(temp0.format(temp0, CheckLand, SprayUWS))
                SafeSend(2, "action|dialog_return\ndialog_name|ultraworldspray")
                if WebhookPTHT then
                    UsedUWS = (PTHT + 1)
                end
                if AutoRespawn then
                    Log("Respawning after UWS...")
                    SafeSend(2, "action|respawn\n")
                    goto step169
                end
                TelePath(0, PlantY)
                ::step169::
                SleepStop(DelayUWS)
                Harvest = true
                goto step431
            end
            temp1 = "Planting finished (empty tiles left: %d). Waiting for trees to grow (no UWS)..."
            Log(temp1.format(temp1, CheckLand))
            if AutoRespawn then
                Log("Respawning...")
                SafeSend(2, "action|respawn\n")
                SleepStop(3000)
                goto step244
            end
            TelePath(199, PlantY)
            ::step244::
            SleepStop(DelayUWS)
            value1, value2 = 0, 0
            temp2, temp3, temp4 = pairs((FarmTiles or {}))
            ::step287::
            temp5, temp6 = temp2(temp3, temp4)
            if temp5 == nil then goto step389 end
            temp4 = temp5
            value3 = temp5
            value4 = temp6
            value5 = SafeTile(value4.x, value4.y)
            if (value5 and (value5.fg == SeedID)) then
                if (value5.extra and (value5.extra.progress == 1)) then
                    value1 = (value1 + 1)
                    goto step385
                end
                value2 = (value2 + 1)
                ::step385::
            end
            goto step287
            ::step389::
            if ((value1 > 0) and (value2 == 0)) then
                SprayUWS = (SprayUWS + 1)
                Harvest = true
                goto step431
            end
            Plant = true
            ::step431::
            goto step440
        end
        Plant = true
        ::step440::
        SleepStop(((MirrorPlant and 2000) or 500))
        goto step769
    end
    if Harvest then
        Harvest = false
        CheckTree = GetTree(true)
        value6 = 0
        temp7, temp8, temp9 = pairs(FarmTiles)
        ::step509::
        temp10 = temp7(temp8, temp9)
        if temp10 == nil then goto step531 end
        temp9 = temp10
        value7 = temp10
        value6 = (value6 + 1)
        goto step509
        ::step531::
        value8, value9 = (CountSeedTiles()), GetTree(false)
        temp11 = "Cek HT: siap=%d, tree=%d, kosong=%d/%d, TreeID=%s"
        LogEvery("htcek", 10, temp11.format(temp11, CheckTree, value8, value9, value6, tostring(SeedID)))
        value10 = function()
            SafeSend(2, "action|respawn\n")
            SleepStop(3000)
        end
        if ((ResumeHT and (CheckTree == 0)) and (value8 > 0)) then
            ResumeHT = false
            value10()
            Plant = true
            goto step748
        end
        if (((0 == CheckTree) and (value8 == 0)) and (value9 >= (value6 / 2))) then
            ResumeHT = false
            value10()
            Log("Harvest finished, switching to Plant.")
            Plant = true
            if (PTHT ~= SprayUWS) then
                Log(("`9[`2CZG `1PTHT`9] `ePTHT `2" .. ((tostring(SprayUWS)) .. "X `4DONE")))
                if WebhookPTHT then
                    Safe("SendInfoPTHT", SendInfoPTHT)
                end
            end
            goto step748
        end
        Harvest = true
        ::step748::
        SleepStop(((MirrorPlant and 2000) or 500))
    end
    ::step769::
end

function GetRemote()
    local temp0, value1
    if ((not (Online())) or (not ScriptRunning)) then
        return
    end
    if ((not Mag) or (not Mag[Now])) then
        return
    end
    value1 = Mag[Now]
    temp0 = "Taking remote from Magplant #%d/%d at X: %d, Y: %d"
    LogOnce("takeremote", temp0.format(temp0, Now, (#Mag), value1.x, value1.y))
    TelePath(value1.x, value1.y)
    Sleep(200)
    SafeRaw({type = 3, value = 32, px = value1.x, py = value1.y, x = (value1.x * 32), y = (value1.y * 32)})
    Sleep(500)
    if TakeRemote then
        TakeRemote = false
        SafeSend(2, ("action|dialog_return\ndialog_name|magplant_edit\nx|" .. (value1.x .. ("|\ny|" .. (value1.y .. "|\nbuttonClicked|getRemote")))))
        Sleep(1000)
    end
end

rangeTrigger = 500

function MoveAboveAndWait(arg1, arg2, arg3, arg4)
    local value5, value6, value7, value8
    arg3 = 500
    arg4 = (arg4 or 5000)
    value5 = 200
    if ((type(TelePath)) == "function") then
        pcall(function()
            TelePath(arg1, (arg2 - 1), arg3)
        end)
    end
    value6 = 0
    ::step60::
    if ((value6 < arg4) and (InWorld())) then
        Sleep(value5)
        value6 = (value6 + value5)
        value7, value8 = MyTile()
        if value7 then
            if ((value7 == arg1) and ((value8 == (arg2 - 1)) or (value8 == arg2))) then
                return true
            end
        end
        goto step60
    end
    return false
end

function GoPath(arg1, arg2, arg3, arg4, arg5)
    local value6
    if (not (InWorld())) then
        return
    end
    SafeRaw({type = arg1, state = arg2, value = arg3, px = arg4, py = arg5, x = (arg4 * 32), y = (arg5 * 32)})
    value6 = GetLocal()
    if ((arg1 == nil) and value6) then
        SendVariantList({[0] = "OnSetPos", [1] = {x = (arg4 * 32), y = (arg5 * 32)}}, value6.netid)
    end
end

function gOgOPath(arg1, arg2)
    GoPath(nil, nil, nil, arg1, arg2)
    GoPath(3, 1, 0, arg1, arg2)
end

function GetPath(arg1, arg2)
    GoPath(nil, nil, nil, arg1, arg2)
end

function TelePath(arg1, arg2)
local temp0, temp1, temp2, temp3, value3, value4, value5, value6, value7, value8,
          value9, value10, value11, value12, value13, value14, value15, value16, value17, value18,
          value19, value20, value21, value22, value23, value24, value25, value26
    if (not (InWorld())) then
        return
    end
    value3 = GetLocal()
    if (value3 and value3.pos) then
        value4 = math.floor((value3.pos.x / 32))
        value5 = math.floor((value3.pos.y / 32))
        value6 = ((math.abs((value4 - arg1))) + (math.abs((value5 - arg2))))
        if (value6 <= 10) then
            ShortDelay = true
            goto step147
        end
        ShortDelay = false
        ::step147::
    end
    if ShortDelay then
        return GetPath(arg1, arg2)
    end
    value7 = value3
    if ((not value7) or (not value7.pos)) then
        return
    end
    value8 = (value7.pos.x // 32)
    value9 = (value7.pos.y // 32)
    if ((value8 == arg1) and (value9 == arg2)) then
        return
    end
    value10 = function(innerarg1)
        return ((((innerarg1 > 0) and 1) or ((innerarg1 < 0) and (- 1))) or 0)
    end
    value11 = 2
    value12 = DelayPath
    value13 = DelayLongPath
    DelayShortPath = 0
    value14 = ((ShortDelay and 0) or value13)
    value15 = value12
    value16 = 5
    value17 = (((TELEPATH_MAX_STEPS and (TELEPATH_MAX_STEPS > 0)) and TELEPATH_MAX_STEPS) or 500)
    value18 = 0
    ::step368::
    if (((((value8 ~= arg1) or (value9 ~= arg2)) and (InWorld())) and ScriptRunning) and (value18 < value17)) then
        value18 = (value18 + 1)
        value19, value20 = (arg1 - value8), (arg2 - value9)
        value21, value22 = value8, value9
        if ((math.abs(value19)) >= (math.abs(value20))) then
            value21 = (value8 + ((value10(value19)) * (math.min(value11, math.abs(value19)))))
            goto step551
        end
        value22 = (value9 + ((value10(value20)) * (math.min(value11, math.abs(value20)))))
        ::step551::
        gOgOPath(value21, value22)
        value23 = false
        temp0 = 1
        temp1 = value16
        temp2 = 1
        temp0 = temp0 + 0
        temp1 = temp1 + 0
        temp2 = temp2 + 0
        if not ((temp2 > 0 and temp0 <= temp1) or (temp2 <= 0 and temp0 >= temp1)) then goto step684 end
        temp3 = temp0
        ::step584::
        value24 = temp3
        Sleep(value14)
        if (not (InWorld())) then
            return
        end
        value25 = GetLocal()
        if (((value25 and value25.pos) and ((value25.pos.x // 32) == value21)) and ((value25.pos.y // 32) == value22)) then
            value23 = true
            goto step684
        end
        temp0 = temp0 + temp2
        if (temp2 > 0 and temp0 <= temp1) or (temp2 <= 0 and temp0 >= temp1) then
            temp3 = temp0
            goto step584
        end
        ::step684::
        if value23 then
            value8, value9 = value21, value22
            goto step767
        end
        value26 = GetLocal()
        if (value26 and value26.pos) then
            value8 = (value26.pos.x // 32)
            value9 = (value26.pos.y // 32)
        end
        Sleep(value15)
        ::step767::
        goto step368
    end
end

function Loop()
local temp0, temp1, temp2, temp3, temp4, temp5, temp6, temp7, temp8, temp9,
          temp10, temp11, temp12, temp13, temp14, temp15, temp16, temp17, temp18, temp19,
          temp20, temp21, temp22, temp23, temp24, temp25, temp26, temp27, temp28, value1,
          value2, value3, value4, value5, value6, value7, value8, value9, value10, value11,
          value12, value13, value14, value15, value16, value17, value18, value19, value20, value21,
          value22, value23, value24, value25
    if ((not (Online())) or (not ScriptRunning)) then
        return
    end
    wrenchMe()
    Sleep(100)
    if ((AutoRespawn and (not Harvest)) and (not RemoteEmpty)) then
        Log("Respawning (Auto Respawn)...")
        SafeSend(2, "action|respawn\n")
        Sleep(3000)
    end
    if TakeUWS then
        AutoTakeConsumables()
    end
    if (ConsumeLucky and (not Plant)) then
        CheckConsume()
    end
    if Ghost then
        Log("Toggling ghost mode (/ghost)")
        SafeSend(2, "action|input\n|text|/ghost")
        Ghost = false
    end
    if ZigZagPTHT then
        value1 = ((Plant and VerticalTiles) or HarvestTiles)
        if ((not value1) or ((#value1) == 0)) then
            Scanning()
            return
        end
        value2 = {}
        temp0, temp1, temp2 = ipairs(value1)
        ::step206::
        temp3, temp4 = temp0(temp1, temp2)
        if temp3 == nil then goto step280 end
        temp2 = temp3
        value3 = temp3
        value4 = temp4
        value2[value4.x] = (value2[value4.x] or {})
        table.insert(value2[value4.x], {x = value4.x, y = value4.y})
        goto step206
        ::step280::
        value5 = {}
        temp5, temp6, temp7 = pairs(value2)
        ::step304::
        temp8, temp9 = temp5(temp6, temp7)
        if temp8 == nil then goto step334 end
        temp7 = temp8
        value6 = temp8
        value7 = temp9
        table.insert(value5, value6)
        goto step304
        ::step334::
        table.sort(value5)
        if MirrorPlant then
            table.sort(value5, function(innerarg1, innerarg2)
                return (innerarg1 > innerarg2)
            end)
        end
        value8 = {}
        temp10, temp11, temp12 = ipairs(value5)
        ::step386::
        temp13, temp14 = temp10(temp11, temp12)
        if temp13 == nil then goto step1470 end
        temp12 = temp13
        value9 = temp13
        value10 = temp14
        if (((not (Online())) or RemoteEmpty) or (not ScriptRunning)) then
            return
        end
        value11 = value2[value10]
        table.sort(value11, function(innerarg1, innerarg2)
            return (innerarg1.y < innerarg2.y)
        end)
        value12 = {}
        value13 = {}
        value14 = ((Harvest and false) or ((value9 % 2) == 0))
        if value14 then
            temp15 = 1
            temp16 = (#value11)
            temp17 = 1
            temp15 = temp15 + 0
            temp16 = temp16 + 0
            temp17 = temp17 + 0
            if not ((temp17 > 0 and temp15 <= temp16) or (temp17 <= 0 and temp15 >= temp16)) then goto step581 end
            temp18 = temp15
            ::step514::
            value15 = temp18
            value16 = (value11[value15].x .. ("," .. value11[value15].y))
            if (not value13[value16]) then
                value13[value16] = true
                value12[((#value12) + 1)] = value11[value15]
            end
            temp15 = temp15 + temp17
            if (temp17 > 0 and temp15 <= temp16) or (temp17 <= 0 and temp15 >= temp16) then
                temp18 = temp15
                goto step514
            end
            ::step581::
            goto step667
        end
        temp19 = (#value11)
        temp20 = 1
        temp21 = (- 1)
        temp19 = temp19 + 0
        temp20 = temp20 + 0
        temp21 = temp21 + 0
        if not ((temp21 > 0 and temp19 <= temp20) or (temp21 <= 0 and temp19 >= temp20)) then goto step667 end
        temp22 = temp19
        ::step600::
        value17 = temp22
        value18 = (value11[value17].x .. ("," .. value11[value17].y))
        if (not value13[value18]) then
            value13[value18] = true
            value12[((#value12) + 1)] = value11[value17]
        end
        temp19 = temp19 + temp21
        if (temp21 > 0 and temp19 <= temp20) or (temp21 <= 0 and temp19 >= temp20) then
            temp22 = temp19
            goto step600
        end
        ::step667::
        if (last_col ~= value10) then
            value19 = ((value14 and value12[1].y) or value12[(#value12)].y)
            Log(string.format("%s At Position X:`2 %d`1 Y:`2 %d", ((Plant and "Planting") or "Harvesting"), value10, value19))
            last_col = value10
        end
        if Plant then
            CheckLand = GetTree(false)
            MissTreeE = (MissTree / 10)
            if (CheckLand <= MissTreeE) then
                Scanning()
                Log("MissTree Reached! Scanning...")
                Sleep(1000)
                return
            end
        end
        temp23, temp24, temp25 = ipairs(value12)
        ::step824::
        temp26, temp27 = temp23(temp24, temp25)
        if temp26 == nil then goto step1468 end
        temp25 = temp26
        value20 = temp26
        value21 = temp27
        if (((not (Online())) or RemoteEmpty) or (not ScriptRunning)) then
            return
        end
        if (pendingcheat and Harvest) then
            pendingcheat = false
            Sleep(2000)
            Log("Re-applying cheat settings after buying cheats...")
            SafeSend(2, ("action|dialog_return\ndialog_name|cheats\ncheck_gems|1\ncheck_autoremote|" .. (CheckRemote .. ("\ncheck_lonely|" .. (CheckLonely .. "")))))
            return
        end
        if PauseAfterKick then
            PauseAfterKick = false
            Log("Pausing after kick...")
            return
        end
        value22 = (value21.x .. ("," .. value21.y))
        if (not value8[value22]) then
            value23 = SafeTile(value21.x, value21.y)
            value24 = ((value23 and value23.fg) or (- 1))
            value25 = ((((value24 == SeedID) and value23.extra) and value23.extra.progress) or (- 1))
            if ((Plant and (value24 == 0)) or (Harvest and (value25 == 1))) then
                TelePath(value21.x, value21.y)
                Sleep(((Plant and DelayPlant) or DelayHarvest))
                value23 = SafeTile(value21.x, value21.y)
                value24 = ((value23 and value23.fg) or (- 1))
                value25 = ((((value24 == SeedID) and value23.extra) and value23.extra.progress) or (- 1))
                if (Plant and (value24 ~= 0)) then
                    value8[value22] = true
                    goto step1383
                end
                if (Harvest and (value25 ~= 1)) then
                    value8[value22] = true
                    goto step1383
                end
                SendPacketRaw(false, {state = 32, x = (value21.x * 32), y = (value21.y * 32)})
                Sleep(10)
                SafeRaw({type = 3, value = ((Plant and 5640) or 18), state = 32, x = (value21.x * 32), y = (value21.y * 32), px = value21.x, py = value21.y})
                value8[value22] = true
                Sleep(20)
                ::step1383::
                goto step1392
            end
            value8[value22] = true
            ::step1392::
        end
        if (MagplantIsEmpty >= 200) then
            temp28 = "Magplant #%d is empty, switching to the next one."
            Log(temp28.format(temp28, Now))
            MagplantIsEmpty = 0
            Now = (((Now < (#Mag)) and (Now + 1)) or 1)
            RemoteEmpty = true
            return
        end
        goto step824
        ::step1468::
        goto step386
        ::step1470::
    end
    if (not (InWorld())) then
        return
    end
    Scanning()
    if (Plant and (PTHT ~= SprayUWS)) then
        PTHT = (PTHT + 1)
        Log(("Progress: `b[`1" .. (PTHT .. ("`0/`1" .. (TotalPTHT .. "`b]")))))
    end
end

function DonePTHT()
    local value1
    math.randomseed(os.time())
    value1 = ("{\n  \"embeds\": [\n    {\n      \"title\": \"<:pog:1585193294697070633> PTHT LOG\",\n      \"color\": 3066993,\n      \"fields\": [\n        {\n          \"name\": \"Status: ALL PTHT DONE!\",\n          \"value\": \"**" .. (Nick .. ("** Just Finished " .. (SprayUWS .. (" / " .. (TotalPTHT .. (" PTHT!\",\n          \"inline\": false\n        }\n      ],\n      \"thumbnail\":{\"url\":\"https://i.ibb.co/p7yCCBV/IMG-20261223-WA0002.jpg\"},\"footer\": {\n        \"text\": \"Today At " .. ((os.date("%H:%M")) .. "\"\n      }\n    }\n  ]\n}\n"))))))))
    SendWebhook(WebhookUrl, value1)
end

function UseUWSWebhook()
    math.randomseed(os.time())
    SendWebhook(WebhookUrl, ("{\"embeds\":[\n  {\n    \"title\":\"<:pog:1585193294697070633> PTHT LOG\",\n    \"color\":3066993,\n    \"fields\":[\n      {\n        \"name\":\"Status: Using UWS...\",\n        \"value\":\"**" .. (Nick .. ("** Just Used **" .. ((tostring(UsedUWS)) .. ("** UWS!\",\n        \"inline\":false\n      }\n    ],\n    \"thumbnail\":{\"url\":\"https://i.ibb.co/p7yCCBV/IMG-20261223-WA0002.jpg\"},\"footer\":{\"text\":\"Today At " .. ((os.date("%H:%M")) .. "\"}\n  }\n]\n}")))))))
end

function ReconnectedWebhook()
    local value1
    math.randomseed(os.time())
    value1 = ("{\n  \"embeds\": [\n    {\n      \"title\": \"<:pog:1585193294697070633> PTHT LOG\",\n      \"color\": 3066993,\n      \"fields\": [\n        {\n          \"name\": \"Status: Success Reconnect!\",\n          \"value\": \"**" .. (Nick .. ("** Now Is In **" .. (WorldName .. ("**\",\n          \"inline\": false\n        }\n      ],\n      \"thumbnail\":{\"url\":\"https://i.ibb.co/p7yCCBV/IMG-20261223-WA0002.jpg\"},\"footer\": {\n        \"text\": \"Today At " .. ((os.date("%H:%M")) .. "\"\n      }\n    }\n  ]\n}\n"))))))
    if WebhookReconnect then
        SendWebhook(WebhookUrl, value1)
        goto step69
    end
    do return end
    ::step69::
end

function ReconnectingWebhook()
    local value1
    math.randomseed(os.time())
    value1 = ("{\n  \"embeds\": [\n    {\n      \"title\": \"<:antidote:1585263250281599067> PTHT LOG\",\n      \"color\": 15158332,\n      \"fields\": [\n        {\n          \"name\": \"Status: Reconnecting...\",\n          \"value\": \"**" .. (Nick .. ("** Is Disconnected!\",\n          \"inline\": false\n        }\n      ],\n      \"thumbnail\":{\"url\":\"https://i.ibb.co/p7yCCBV/IMG-20261223-WA0002.jpg\"},\"footer\": {\n        \"text\": \"Today At " .. ((os.date("%H:%M")) .. "\"\n      }\n    }\n  ]\n}\n"))))
    if WebhookReconnect then
        SendWebhook(WebhookUrl, value1)
        goto step63
    end
    do return end
    ::step63::
end

function BypassLoginWebhook()
    local value1
    math.randomseed(os.time())
    value1 = ("{\n  \"embeds\": [\n    {\n      \"title\": \"<:antidote:1585263250281599067> PTHT LOG\",\n      \"color\": 16753920,\n      \"fields\": [\n        {\n          \"name\": \"Status: Bypassing Reconnect...\",\n          \"value\": \"**" .. (Nick .. ("** Is Disconnected!\",\n          \"inline\": false\n        }\n      ],\n      \"thumbnail\":{\"url\":\"https://i.ibb.co/p7yCCBV/IMG-20261223-WA0002.jpg\"},\"footer\": {\n        \"text\": \"Today At " .. ((os.date("%H:%M")) .. "\"\n      }\n    }\n  ]\n}\n"))))
    SendWebhook(WebhookUrl, value1)
end

function SendInfoPTHT()
    local temp0, temp1, temp2, temp3, temp4, value1, value2, value3, value4
    math.randomseed(os.time())
    Gems = GetGems()
    Songpyeon = (((pcall(inv)) and (inv(1056))) or Songpyeon)
    Clover = (((pcall(inv)) and (inv(528))) or Clover)
    UWS = ((((type(inv)) == "function") and (inv(12600))) or UWS)
    value1 = 0
    PTHT_durations = (PTHT_durations or {})
    PTHT_startTime = (PTHT_startTime or ((os and (os.time())) or 0))
    value1 = ((os.time()) - PTHT_startTime)
    table.insert(PTHT_durations, value1)
    value2 = 0
    temp0, temp1, temp2 = ipairs(PTHT_durations)
    ::step222::
    temp3, temp4 = temp0(temp1, temp2)
    if temp3 == nil then goto step250 end
    temp2 = temp3
    value3 = temp3
    value4 = temp4
    value2 = (value2 + value4)
    goto step222
    ::step250::
    PTHT_startTime = os.time()
    Log(("Sending PTHT status webhook (cycle time " .. ((FTime(value1)) .. ")...")))
    SendWebhook(WebhookUrl, ("{\"embeds\":[{\n\"title\":\"" .. ((Emo("pog", "👑")) .. (" CZG PTHT " .. ((Emo("pog", "👑")) .. ("\",\n\"color\":13938487,\n\"description\":\"> " .. ((Emo("player", "🟢")) .. (" **" .. ((tostring(Nick)) .. ("** · update <t:" .. ((tostring(os.time())) .. (":R>\\n━━━━━━━━━━━━━━━━━━━━\",\n\"fields\":[\n{\"name\":\"" .. ((Emo("globe", "🌍")) .. (" World\",\"value\":\"> **" .. ((tostring(WorldName)) .. ("**\",\"inline\":false},\n{\"name\":\"" .. ((Emo("gems", "💎")) .. (" Gems\",\"value\":\"> `" .. ((tostring(FNum(Gems))) .. ("`\",\"inline\":false},\n{\"name\":\"" .. ((Emo("magplant", "🧲")) .. (" Magplant\",\"value\":\"> `" .. ((tostring(Now)) .. (" / " .. ((tostring((#Mag))) .. ("`\",\"inline\":false},\n{\"name\":\"" .. ((Emo("clover", "🍀")) .. (" Buff\",\"value\":\"> " .. ((Emo("songpeypon", "🌙")) .. (" `" .. ((tostring((Songpyeon or 0))) .. ("`  " .. ((Emo("clover", "🍀")) .. (" `" .. ((tostring((Clover or 0))) .. ("`\",\"inline\":false},\n{\"name\":\"" .. ((Emo("pogtree", "🌳")) .. (" Total PTHT\",\"value\":\"> `" .. ((tostring(SprayUWS)) .. (" / " .. ((tostring(TotalPTHT)) .. ("`\",\"inline\":false},\n{\"name\":\"" .. ((Emo("uws", "🧪")) .. (" UWS\",\"value\":\"> Sisa: `" .. ((tostring(UWS)) .. ("`\\n> Terpakai: `" .. ((tostring((UWSTerpakai or 0))) .. ("`\",\"inline\":false},\n{\"name\":\"⏱️ Waktu 1x PTHT\",\"value\":\"> `" .. ((tostring(FTime(value1))) .. ("`\",\"inline\":false},\n{\"name\":\"🕒 Uptime\",\"value\":\"> `" .. ((tostring(FTime(((os.time()) - StartTime)))) .. ("`\",\"inline\":false}\n],\n\"thumbnail\":{\"url\":\"https://i.ibb.co/p7yCCBV/IMG-20261223-WA0002.jpg\"},\"footer\":{\"text\":\"CZG PTHT (Today At " .. ((os.date("%H:%M")) .. ")\"}\n}]}")))))))))))))))))))))))))))))))))))))))))))))))))))))
end

function FNum(arg1)
    arg1 = ((tonumber(arg1)) or 0)
    if (arg1 >= 1000000000.0) then
        return string.format("%.2fB", (arg1 / 1000000000.0))
    end
    if (arg1 >= 1000000.0) then
        return string.format("%.1fM", (arg1 / 1000000.0))
    end
    if (arg1 >= 1000.0) then
        return string.format("%.0fK", (arg1 / 1000.0))
    end
    do return tostring(arg1) end
end

wasOffline = false
offlineSince = 0
reconnectTries = 0
lastBypassWarn = 0

function ResetStateAfterJoin()
    Ghost = false
    clover = false
    cheat = false
    pendingcheat = false
    PauseAfterKick = false
    MagplantIsEmpty = 0
    GetRemoteIs = false
    RemoteEmpty = true
    PendingLoop = false
    last_col = nil
    ResetLogOnce("takeremote")
    Log("Rejoin complete. Taking a new Magplant remote...")
end

function EnsureInWorld()
    if not ScriptRunning then
        return false
    end
    local currentWorld = GetWorld()
    local wrongWorld = false
    if currentWorld ~= nil and WorldName then
        local currentName = tostring(currentWorld.name or ""):upper()
        wrongWorld = (currentName ~= '' and currentName ~= tostring(WorldName):upper())
    end
    if currentWorld ~= nil and not wrongWorld then
        if wasOffline then
            SleepStop(2500)
            if GetWorld() == nil or not ScriptRunning then
                return false
            end
            wasOffline = false
            reconnectTries = 0
            Log("`2Successfully Join World")
            if WebhookPTHT and DCReported then
                DCReported = false
                ReconnectedWebhook()
            end
            ResetStateAfterJoin()
        end
        return true
    end
    if wrongWorld and not wasOffline then
        ScriptRunning = false
        Log("`4Kamu pindah world, PTHT dihentikan. Tekan Start lagi di world farm.")
        return false
    end
    if not wasOffline then
        wasOffline = true
        offlineSince = os and os.time() or 0
        reconnectTries = 0
        if currentWorld == nil then
            Log("`4Disconnected! Reconnecting...")
            if WebhookPTHT and os.time() - (LastDCReport or 0) >= 600 then
                LastDCReport = os.time()
                DCReported = true
                WebhookTimeout = 2500
                if BypassLogin then
                    BypassLoginWebhook()
                else
                    ReconnectingWebhook()
                end
                WebhookTimeout = nil
            end
        end
    end
    reconnectTries = reconnectTries + 1
    if currentWorld == nil then
        if BypassLogin then
            if lastUid and savedVariants[lastUid] then
                Log(("Reconnect attempt #%d (Bypass Login)"):format(reconnectTries))
                bypass()
            else
                local now = os and os.time() or 0
                if now - lastBypassWarn >= 30 then
                    lastBypassWarn = now
                    Log("`4Bypass Login is enabled but no account is selected. Open GUI > General Settings > click 'Login as ...' (if N/A, click 'Setting Now').")
                end
                SleepStop(2000)
            end
            return false
        end
        SleepStop(2000)
    end
    if not ScriptRunning then
        return false
    end
    Log(("Back To `0%s (attempt #%d)"):format(tostring(WorldName), reconnectTries))
    SendPacket(3, "action|join_request\nname|" .. tostring(WorldName) .. "\ninvitedWorld|0")
    for attempt = 1, DelayEntering // 500 do
        SleepStop(500)
        if GetWorld() ~= nil or not ScriptRunning then
            break
        end
    end
    return false
end

function Entering()
    if (not (EnsureInWorld())) then
        return
    end
    if Ghost then
        Log("Toggling ghost mode (/ghost)")
        SafeSend(2, "action|input\n|text|/ghost")
        Sleep(100)
        wrenchMe()
    end
    if RemoteEmpty then
        Sleep(800)
        if (not GetRemoteIs) then
            GetRemote()
            goto step91
        end
        GetRemoteIs = false
        RemoteEmpty = false
        PendingLoop = true
        ::step91::
    end
    if (AutoRespawn and PendingLoop) then
        SafeChange("[C] Modfly", false)
        SafeChange("[C] Modfly v2", false)
        if (MoveAboveAndWait(PointX, PointY, rangeTrigger, 5000)) then
            Log("Arrived at CheckPoint: enabling Loop PTHT.")
            PendingLoop = false
            Sleep(1000)
            SafeChange("[C] Modfly", true)
            goto step209
        end
        if (InWorld()) then
            Log("Finding CheckPoint XY.. (failed to arrive)")
            SafeChange("[C] Modfly", false)
            SafeChange("[C] Modfly v2", false)
            Sleep(2000)
        end
        ::step209::
    end
    Loop()
end

function StartPTHT(arg1)
local temp0, temp1, temp2, temp3, temp4, temp5, temp6, temp7, value2, value3,
          value4, value5, value6, value7, value8, value9
    arg1 = (arg1 or RunToken)
    if (not (InWorld())) then
        Log("`4Please enter a world before starting PTHT!")
        TextOverlay("`4Please enter a world before starting PTHT!")
        return
    end
    if ((not Mag) or ((#Mag) == 0)) then
        Log("`7Please Set Magplant Background")
        TextOverlay("`4No Magplant found! Check BackgroundID.")
        return
    end
    if (os or (not LogFilePTHT)) then
        if (os or (not WebhookPTHT)) then
            ZigZagPTHT = true
            WorldName = ((GetWorld()).name or "Unknown")
            Log("`8Please Wait A Moment...")
            Sleep(200)
            SafeChange("[C] Modfly", true)
            SafeChange("Fast fall shortcut (S / arrow down)", false)
            wasOffline = false
            reconnectTries = 0
            DelayEntering = 8000
            MagplantIsEmpty = 0
            Kicked = 0
            CheckRemote = ((AutoRemote and 1) or 0)
            CheckLonely = ((Lonely and 1) or 0)
            value2 = GetLocal()
            temp1 = (tostring(value2.name))
            temp0 = (temp1.gsub(temp1, "`(%S)", ""))
            Nick = (((value2 and value2.name) and (temp0.match(temp0, "%S+"))) or "Unknown")
            StartTime = ((os and (os.time())) or 0)
            SprayUWS = StartCount
            RemoteEmpty = true
            PTHT = StartCount
            Harvest = true
            Plant = false
            Ghost = false
            PendingLoop = false
            GetRemoteIs = false
            RemoveHooks()
            if PasangBlokirSB then
                PasangBlokirSB()
            end
            AddHook("OnDraw", "PTHT_GUI", PTHT_GUI)
            Now = 1
            PTHT_durations = {}
            PTHT_startTime = ((os and (os.time())) or 0)
            Log(("Starting PTHT | World: " .. ((tostring(WorldName)) .. (" | Account: " .. ((tostring(Nick)) .. (" | Magplants: " .. (#Mag)))))))
            Log(("Tree ID: " .. ((tostring(SeedID)) .. (" | Plant Y: " .. ((tostring(PlantY)) .. (" | Start: " .. ((tostring(StartCount)) .. ("/" .. ((tostring(TotalPTHT)) .. (" | Use UWS: " .. ((tostring(UseUWS)) .. (" | Mirror: " .. (tostring(MirrorPlant))))))))))))))
            Log(("Bypass Login: " .. ((tostring(BypassLogin)) .. (" | Auto Remote: " .. ((tostring(AutoRemote)) .. (" | Auto Respawn: " .. ((tostring(AutoRespawn)) .. (" | Webhook: " .. (tostring(WebhookPTHT))))))))))
            if AutoBuyCheats then
                Log("Buying cheats...")
                SendPacket(2, "action|dialog_return\ndialog_name|buycheat\ndialog_name|cheats\nbuttonClicked|1\n")
                Sleep(2000)
            end
            AddHook("onvariant", "onvariant", onvariant)
            Sleep(2000)
            SendPacket(2, ("action|dialog_return\ndialog_name|cheats\ncheck_gems|1\ncheck_autoremote|" .. (CheckRemote .. ("\ncheck_lonely|" .. (CheckLonely .. "")))))
            Sleep(2000)
            SleepStop(DelayEntering)
            if ((not ScriptRunning) or (RunToken ~= arg1)) then
                return
            end
            value3, value4 = 0, 0
            temp2, temp3, temp4 = pairs((FarmTiles or {}))
            ::step737::
            temp5, temp6 = temp2(temp3, temp4)
            if temp5 == nil then goto step839 end
            temp4 = temp5
            value5 = temp5
            value6 = temp6
            value7 = SafeTile(value6.x, value6.y)
            if (value7 and (value7.fg == SeedID)) then
                if (value7.extra and (value7.extra.progress == 1)) then
                    value3 = (value3 + 1)
                    goto step835
                end
                value4 = (value4 + 1)
                ::step835::
            end
            goto step737
            ::step839::
            Harvest = (value3 > 0)
            ResumeHT = Harvest
            Plant = (not Harvest)
            temp7 = "Cek awal: siap=%d, belum siap=%d -> %s"
            Log(temp7.format(temp7, value3, value4, ((Harvest and "HARVEST") or "PLANT")))
            Scanning()
            Log("Scanning...")
            Sleep(200)
            if ((type(TotalPTHT)) == "number") then
                ::step932::
                if (ScriptRunning and (RunToken == arg1)) then
                    value8, value9 = pcall(Entering)
                    if (not value8) then
                        Log(("`4Loop error: " .. (tostring(value9))))
                        Sleep(2000)
                    end
                    if ((ScriptRunning and (RunToken == arg1)) and (PTHT >= TotalPTHT)) then
                        Log(("ALL PTHT TOTAL " .. (PTHT .. "X IS DONE!")))
                        Log("`9[`2CZG `1PTHT`9] `4ALL PTHT `2DONE")
                        Sleep(820)
                        if WebhookPTHT then
                            Safe("DonePTHT", DonePTHT)
                        end
                        goto step1071
                    end
                    Sleep(50)
                    goto step932
                end
                ::step1071::
                goto step1080
            end
            Log("`9Set TotalPTHT > 0 for continue PTHT.")
            ::step1080::
            goto step1089
        end
        Log("`9Turn On API MakeRequest & os for Webhook")
        ::step1089::
        goto step1098
    end
    Log("`9Turn On API io & os for Log PTHT")
    ::step1098::
end

GUI_open = GUI_open == nil and true or GUI_open
ScriptRunning = false
StopRequested = StopRequested == nil and false or StopRequested
ConfigPath = ConfigPath or "CZG-PTHT-SETTING.json"
local defaults = {
    Android = false,
    Windows = false,
    SeedID = PotSeedID,
    BackgroundID = 298,
    StartCount = 0,
    TotalPTHT = 3000,
    PlantY = 0,
    DelayPath = 700,
    DelayLongPath = 150,
    MaxRadius = 10,
    DelayPlant = 100,
    DelayHarvest = 250,
    UseMRAY = true,
    UseUWS = false,
    DelayUWS = 10500,
    TakeUWS = false,
    UseVending = false,
    VendingX = 0,
    VendingY = 0,
    DelayTake = 1000,
    ConsumeLucky = false,
    AutoRespawn = false,
    PointX = 0,
    PointY = 0,
    MissTree = 500,
    MirrorPlant = false,
    Radio = false,
    AutoRemote = false,
    Lonely = false,
    AutoBuyCheats = true,
    AntiLag = false,
    BypassLogin = false,
    WebhookPTHT = true,
    WebhookReconnect = false,
    WebhookUrl = ""
}
for key, defaultValue in pairs(defaults) do
    if _G[key] == nil then
        _G[key] = defaultValue
    end
end

local function serialize_table(arg1, arg2)
local temp0, temp1, temp2, temp3, temp4, temp5, temp6, temp7, temp8, temp9,
          temp10, temp11, temp12, temp13, temp14, value3, value4, value5, value6, value7,
          value8, value9, value10, value11, value12, value13, value14
    arg2 = (arg2 or "")
    value3 = {[1] = "return {\n"}
    value4 = (arg2 .. "  ")
    temp0, temp1, temp2 = pairs(arg1)
    ::step56::
    temp3, temp4 = temp0(temp1, temp2)
    if temp3 == nil then goto step694 end
    temp2 = temp3
    value5 = temp3
    value6 = temp4
    value7 = nil
    temp5 = value5
    if (((type(value5)) == "string") and (temp5.match(temp5, "^%a[%w_]*$"))) then
        value7 = (value5 .. " = ")
        goto step141
    end
    value7 = ("[" .. ((tostring(value5)) .. "] = "))
    ::step141::
    if ((type(value6)) == "number") then
        table.insert(value3, (value4 .. (value7 .. ((tostring(value6)) .. ",\n"))))
        goto step692
    end
    if ((type(value6)) == "boolean") then
        table.insert(value3, (value4 .. (value7 .. (((value6 and "true") or "false") .. ",\n"))))
        goto step692
    end
    if ((type(value6)) == "string") then
        temp7 = value6
        temp6 = (temp7.gsub(temp7, "\\", "\\\\"))
        value8 = temp6.gsub(temp6, "\"", "\\\"")
        table.insert(value3, (value4 .. (value7 .. ("\"" .. (value8 .. "\",\n")))))
        goto step692
    end
    if ((type(value6)) == "table") then
        value9 = {[1] = "{\n"}
        value10 = (value4 .. "  ")
        temp8, temp9, temp10 = pairs(value6)
        ::step361::
        temp11, temp12 = temp8(temp9, temp10)
        if temp11 == nil then goto step620 end
        temp10 = temp11
        value11 = temp11
        value12 = temp12
        value13 = ((((type(value11)) == "string") and ("[\"" .. (value11 .. "\"] = "))) or ("[" .. ((tostring(value11)) .. "] = ")))
        if ((type(value12)) == "number") then
            table.insert(value9, (value10 .. (value13 .. ((tostring(value12)) .. ",\n"))))
            goto step618
        end
        if ((type(value12)) == "boolean") then
            table.insert(value9, (value10 .. (value13 .. (((value12 and "true") or "false") .. ",\n"))))
            goto step618
        end
        if ((type(value12)) == "string") then
            temp14 = value12
            temp13 = (temp14.gsub(temp14, "\\", "\\\\"))
            value14 = temp13.gsub(temp13, "\"", "\\\"")
            table.insert(value9, (value10 .. (value13 .. ("\"" .. (value14 .. "\",\n")))))
            goto step618
        end
        table.insert(value9, (value10 .. (value13 .. ("\"" .. ((tostring(value12)) .. "\",\n")))))
        ::step618::
        goto step361
        ::step620::
        table.insert(value9, (value4 .. "},\n"))
        table.insert(value3, (value4 .. (value7 .. (table.concat(value9)))))
        goto step692
    end
    table.insert(value3, (value4 .. (value7 .. ("\"" .. ((tostring(value6)) .. "\",\n")))))
    ::step692::
    goto step56
    ::step694::
    table.insert(value3, (arg2 .. "}\n"))
    return table.concat(value3)
end

local function ensure_dir(arg1)
    local temp0, temp1, temp2, value2, value3
    if (not (os and os.execute)) then
        return false
    end
    temp0 = arg1
    value2 = temp0.match(temp0, "^(.*)[/\\]")
    if ((not value2) or (value2 == "")) then
        return true
    end
    temp1 = "mkdir -p \"%s\""
    value3 = os.execute(temp1.format(temp1, value2))
    if ((value3 == 0) or (value3 == true)) then
        return true
    end
    temp2 = "mkdir \"%s\""
    value3 = os.execute(temp2.format(temp2, value2))
    return ((value3 == 0) or (value3 == true))
end

local function get_save_paths(arg1)
    local temp0, value2, value3, value4, value5
    value2 = {}
    arg1 = (arg1 or "CZG-PTHT-SETTING.json")
    if Android then
        table.insert(value2, ("/storage/emulated/0/Android/media/com.rtsoft.growtopia/scripts/" .. arg1))
        table.insert(value2, ("/sdcard/Android/media/com.rtsoft.growtopia/scripts/" .. arg1))
        table.insert(value2, arg1)
    end
    if Windows then
        value3, value4 = pcall(function()
            return os.getenv("LOCALAPPDATA")
        end)
        if ((value3 and value4) and (value4 ~= "")) then
            temp0 = value4
            value5 = ((temp0.gsub(temp0, "\\", "\\\\")) .. ("\\Growtopia\\scripts\\" .. arg1))
            table.insert(value2, value5)
        end
        table.insert(value2, arg1)
    end
    if ((#value2) == 0) then
        table.insert(value2, arg1)
    end
    return value2
end

function SaveConfig(path)
    if not EnsurePlatform(false) then
        return false
    end
    path = path or ConfigPath or "CZG-PTHT-SETTING.json"
    local settings = {
        Android = Android,
        Windows = Windows,
        SeedID = SeedID,
        BackgroundID = BackgroundID,
        StartCount = StartCount,
        TotalPTHT = TotalPTHT,
        PlantY = PlantY,
        DelayPath = DelayPath,
        DelayLongPath = DelayLongPath,
        MaxRadius = MaxRadius,
        DelayPlant = DelayPlant,
        DelayHarvest = DelayHarvest,
        UseMRAY = UseMRAY,
        UseUWS = UseUWS,
        DelayUWS = DelayUWS,
        TakeUWS = TakeUWS,
        UseVending = UseVending,
        VendingX = VendingX,
        VendingY = VendingY,
        DelayTake = DelayTake,
        ConsumeLucky = ConsumeLucky,
        AutoRespawn = AutoRespawn,
        PointX = PointX,
        PointY = PointY,
        MissTree = MissTree,
        MirrorPlant = MirrorPlant,
        Radio = Radio,
        AutoRemote = AutoRemote,
        Lonely = Lonely,
        AutoBuyCheats = AutoBuyCheats,
        AntiLag = AntiLag,
        BypassLogin = BypassLogin,
        WebhookPTHT = WebhookPTHT,
        WebhookReconnect = WebhookReconnect,
        WebhookUrl = WebhookUrl
    }
    local serialized = serialize_table(settings)
    local paths = get_save_paths(path)
    local lastError
    for index, candidate in ipairs(paths) do
        local opened, file, openError = pcall(io.open, candidate, "w")
        if opened and not file then
            pcall(ensure_dir, candidate)
            opened, file, openError = pcall(io.open, candidate, "w")
        end
        if not opened then
            openError = file
            file = nil
        end
        if not file then
            lastError = tostring(openError or "io.open failed")
        else
            local written, writeError = pcall(function()
                file:write(serialized)
                file:close()
            end)
            if written then
                TextOverlay("`2Config saved: " .. tostring(candidate))
                Log("SaveConfig -> " .. tostring(candidate))
                return true
            else
                lastError = tostring(writeError)
            end
        end
    end
    TextOverlay("`4Failed save config: " .. (lastError or "unknown"))
    Log("SaveConfig error: " .. tostring(lastError))
    return false
end

function LoadConfig(path)
    if not EnsurePlatform(false) then
        return false
    end
    path = path or ConfigPath or "CZG-PTHT-SETTING.json"
    local paths = get_save_paths(path)
    for index, candidate in ipairs(paths) do
        local opened, file = pcall(io.open, candidate, "r")
        if not opened then
            file = nil
        end
        if file then
            file:close()
            local loaded, result = pcall(function()
                return dofile(candidate)
            end)
            if loaded and type(result) == "table" then
                local config = result
                Android = pick(config.Android, Android)
                Windows = pick(config.Windows, Windows)
                SeedID = pick(config.SeedID, SeedID)
                BackgroundID = pick(config.BackgroundID, BackgroundID)
                StartCount = pick(config.StartCount, StartCount)
                TotalPTHT = pick(config.TotalPTHT, TotalPTHT)
                PlantY = pick(config.PlantY, PlantY)
                DelayPath = pick(config.DelayPath, DelayPath)
                DelayLongPath = pick(config.DelayLongPath, DelayLongPath)
                MaxRadius = pick(config.MaxRadius, MaxRadius)
                DelayPlant = pick(config.DelayPlant, DelayPlant)
                DelayHarvest = pick(config.DelayHarvest, DelayHarvest)
                UseMRAY = pick(config.UseMRAY, UseMRAY)
                UseUWS = pick(config.UseUWS, UseUWS)
                DelayUWS = pick(config.DelayUWS, DelayUWS)
                TakeUWS = pick(config.TakeUWS, TakeUWS)
                UseVending = pick(config.UseVending, UseVending)
                VendingX = pick(config.VendingX, VendingX)
                VendingY = pick(config.VendingY, VendingY)
                DelayTake = pick(config.DelayTake, DelayTake)
                ConsumeLucky = pick(config.ConsumeLucky, ConsumeLucky)
                AutoRespawn = pick(config.AutoRespawn, AutoRespawn)
                PointX = pick(config.PointX, PointX)
                PointY = pick(config.PointY, PointY)
                MissTree = pick(config.MissTree, MissTree)
                MirrorPlant = pick(config.MirrorPlant, MirrorPlant)
                Radio = pick(config.Radio, Radio)
                AutoRemote = pick(config.AutoRemote, AutoRemote)
                Lonely = pick(config.Lonely, Lonely)
                AutoBuyCheats = pick(config.AutoBuyCheats, AutoBuyCheats)
                AntiLag = pick(config.AntiLag, AntiLag)
                BypassLogin = false
                WebhookPTHT = pick(config.WebhookPTHT, WebhookPTHT)
                WebhookReconnect = pick(config.WebhookReconnect, WebhookReconnect)
                WebhookUrl = pick(config.WebhookUrl, WebhookUrl)
                EnsurePlatform(true)
                PlantFar = UseMRAY and 10 or 1
                CheckRemote = AutoRemote and 1 or 0
                CheckLonely = Lonely and 1 or 0
                ActiveLag()
                TextOverlay("`2Config loaded: " .. tostring(candidate))
                Log("LoadConfig -> " .. tostring(candidate))
                Log(("Config values -> UseUWS=%s, MirrorPlant=%s, AutoRespawn=%s, BypassLogin=%s, Webhook=%s"):format(tostring(UseUWS), tostring(MirrorPlant), tostring(AutoRespawn), tostring(BypassLogin), tostring(WebhookPTHT)))
                return true
            else
                TextOverlay("`4Invalid config format: " .. tostring(candidate))
            end
        end
    end
    TextOverlay("`4Config not found")
    return false
end

function ResetDefaults()
    for key, defaultValue in pairs(defaults) do
        _G[key] = defaultValue
    end
    EnsurePlatform(true)
    PlantFar = UseMRAY and 10 or 1
    ActiveLag()
    Log("Defaults restored")
    TextOverlay("`2Defaults restored")
end

local function RecalcDerived()
    PlantFar = ((UseMRAY and 10) or 1)
    if (GetTile(209, 0)) then
        PlantX = 210
        goto step127
    end
    if (GetTile(199, 0)) then
        PlantX = 200
        goto step127
    end
    if (GetTile(149, 0)) then
        PlantX = 150
        goto step127
    end
    if (GetTile(99, 0)) then
        PlantX = 100
        goto step127
    end
    if (GetTile(29, 0)) then
        PlantX = 30
        goto step127
    end
    PlantX = 0
    ::step127::
    PlantX = (PlantX - PlantFar)
    StartY = (((0 == (PlantY % 2)) and 0) or 1)
    FarmTiles = GetFarm()
    HarvestTiles = GetHarvest()
    VerticalTiles = GetVertical()
end

local function RecalcMag()
    local value1, value2
    value1, value2 = pcall(function()
local innertemp0, innertemp1, innertemp2, innertemp3, innertemp4, innertemp5, innertemp6, innertemp7, innervalue1, innervalue2,
              innervalue3, innervalue4
        innervalue1 = {}
        if (GetTile and GetMag) then
            if (GetTile(209, 0)) then
                innervalue1 = GetMag(209, 209)
                goto step160
            end
            if (GetTile(199, 0)) then
                innervalue1 = GetMag(199, 199)
                goto step160
            end
            if (GetTile(149, 0)) then
                innervalue1 = GetMag(149, 149)
                goto step160
            end
            if (GetTile(99, 0)) then
                innervalue1 = GetMag(99, 59)
                goto step160
            end
            if (GetTile(29, 0)) then
                innervalue1 = GetMag(29, 29)
                goto step160
            end
            innervalue1 = {}
            ::step160::
            goto step291
        end
        innervalue1 = {}
        innertemp0 = 0
        innertemp1 = 209
        innertemp2 = 1
        innertemp0 = innertemp0 + 0
        innertemp1 = innertemp1 + 0
        innertemp2 = innertemp2 + 0
        if not ((innertemp2 > 0 and innertemp0 <= innertemp1) or (innertemp2 <= 0 and innertemp0 >= innertemp1)) then goto step291 end
        innertemp3 = innertemp0
        ::step183::
        innervalue2 = innertemp3
        innertemp4 = 0
        innertemp5 = 209
        innertemp6 = 1
        innertemp4 = innertemp4 + 0
        innertemp5 = innertemp5 + 0
        innertemp6 = innertemp6 + 0
        if not ((innertemp6 > 0 and innertemp4 <= innertemp5) or (innertemp6 <= 0 and innertemp4 >= innertemp5)) then goto step288 end
        innertemp7 = innertemp4
        ::step204::
        innervalue3 = innertemp7
        innervalue4 = (GetTile and (GetTile(innervalue3, innervalue2)))
        if ((innervalue4 and (innervalue4.fg == 5638)) and (innervalue4.bg == BackgroundID)) then
            table.insert(innervalue1, {x = innervalue3, y = innervalue2})
        end
        innertemp4 = innertemp4 + innertemp6
        if (innertemp6 > 0 and innertemp4 <= innertemp5) or (innertemp6 <= 0 and innertemp4 >= innertemp5) then
            innertemp7 = innertemp4
            goto step204
        end
        ::step288::
        innertemp0 = innertemp0 + innertemp2
        if (innertemp2 > 0 and innertemp0 <= innertemp1) or (innertemp2 <= 0 and innertemp0 >= innertemp1) then
            innertemp3 = innertemp0
            goto step183
        end
        ::step291::
        Mag = (innervalue1 or {})
        Now = 1
        if TextOverlay then
            TextOverlay(("`2Mag recalculated: " .. (tostring((#Mag)))))
        end
        Log(("RecalcMag -> " .. ((tostring((#Mag))) .. (" magplants found (bg=" .. ((tostring(BackgroundID)) .. ")")))))
        return (#Mag)
    end)
    if (not value1) then
        Log(("RecalcMag error: " .. (tostring(value2))))
    end
end

function ApplyGUI()
    Android = Android and true or false
    Windows = Windows and true or false
    SeedID = tonumber(SeedID) or SeedID
    BackgroundID = tonumber(BackgroundID) or BackgroundID
    StartCount = tonumber(StartCount) or StartCount
    TotalPTHT = tonumber(TotalPTHT) or TotalPTHT
    PlantY = tonumber(PlantY) or PlantY
    DelayPath = tonumber(DelayPath) or DelayPath
    DelayLongPath = tonumber(DelayLongPath) or DelayLongPath
    MaxRadius = tonumber(MaxRadius) or MaxRadius
    DelayPlant = tonumber(DelayPlant) or DelayPlant
    DelayHarvest = tonumber(DelayHarvest) or DelayHarvest
    UseMRAY = UseMRAY and true or false
    UseUWS = UseUWS and true or false
    DelayUWS = tonumber(DelayUWS) or DelayUWS
    TakeUWS = TakeUWS and true or false
    UseVending = UseVending and true or false
    VendingX = tonumber(VendingX) or VendingX
    VendingY = tonumber(VendingY) or VendingY
    DelayTake = DelayTake or 1000
    ConsumeLucky = ConsumeLucky and true or false
    AutoRespawn = AutoRespawn and true or false
    PointX = tonumber(PointX) or PointX
    PointY = tonumber(PointY) or PointY
    MissTree = tonumber(MissTree) or MissTree
    MirrorPlant = MirrorPlant and true or false
    Radio = Radio and true or false
    AutoRemote = AutoRemote and true or false
    Lonely = Lonely and true or false
    AutoBuyCheats = AutoBuyCheats and true or false
    AntiLag = AntiLag and true or false
    BypassLogin = false
    WebhookPTHT = WebhookPTHT and true or false
    WebhookReconnect = WebhookReconnect and true or false
    WebhookUrl = tostring((WebhookUrl and WebhookUrl ~= "") and WebhookUrl or "")
    CheckRemote = AutoRemote and 1 or 0
    CheckLonely = Lonely and 1 or 0
    if Online() then
        RecalcMag()
        RecalcDerived()
    else
        Log("`9Not in a world: Magplant / farm scan skipped.")
    end
    ActiveLag()
    if TextOverlay then
        TextOverlay("`2GUI applied to script settings")
    end
    Log("ApplyGUI -> settings applied")
end

local function PushTheme()
    local temp0, temp1, temp2, temp3, temp4, value1, value2, value3, value4
    value1 = 0
    value2 = {
        [1] = {[1] = "WindowBg", [2] = 0.07, [3] = 0.07, [4] = 0.09, [5] = 0.96},
        [2] = {[1] = "TitleBgActive", [2] = 0.55, [3] = 0.42, [4] = 0.05, [5] = 1},
        [3] = {[1] = "Tab", [2] = 0.22, [3] = 0.18, [4] = 0.05, [5] = 1},
        [4] = {[1] = "TabHovered", [2] = 0.9, [3] = 0.7, [4] = 0.15, [5] = 1},
        [5] = {[1] = "TabActive", [2] = 0.7, [3] = 0.52, [4] = 0.08, [5] = 1},
        [6] = {[1] = "Button", [2] = 0.55, [3] = 0.42, [4] = 0.08, [5] = 1},
        [7] = {[1] = "ButtonHovered", [2] = 0.8, [3] = 0.62, [4] = 0.12, [5] = 1},
        [8] = {[1] = "ButtonActive", [2] = 0.95, [3] = 0.75, [4] = 0.18, [5] = 1},
        [9] = {[1] = "FrameBg", [2] = 0.16, [3] = 0.15, [4] = 0.12, [5] = 1},
        [10] = {[1] = "CheckMark", [2] = 0x1p+0, [3] = 0.82, [4] = 0.2, [5] = 1}
    }
    temp0, temp1, temp2 = ipairs(value2)
    ::step384::
    temp3, temp4 = temp0(temp1, temp2)
    if temp3 == nil then goto step423 end
    temp2 = temp3
    value3 = temp3
    value4 = temp4
    if (pcall(function()
        ImGui.PushStyleColor(ImGui.Col[value4[1]], ImVec4(value4[2], value4[3], value4[4], value4[5]))
    end)) then
        value1 = (value1 + 1)
    end
    goto step384
    ::step423::
    return value1
end

local function PopTheme(arg1)
    if (arg1 > 0) then
        pcall(ImGui.PopStyleColor, arg1)
    end
end

function PTHT_GUI()
    GUI_open = GUI_open == nil and true or GUI_open
    local theme = PushTheme()
    local windowOpen = ImGui.Begin("CZG PTHT V2.32")
    if not windowOpen then
        ImGui.End()
        PopTheme(theme)
        return
    end
    ImGui.Text("Platform Selection:")
    local changedAndroid, newAndroid = ImGui.Checkbox("Android", Android)
    if changedAndroid then
        Android = newAndroid
        if Android then
            Windows = false
        end
    end
    ImGui.SameLine()
    local changedWindows, newWindows = ImGui.Checkbox("Windows", Windows)
    if changedWindows then
        Windows = newWindows
        if Windows then
            Android = false
        end
    end
    ImGui.Separator()
    ImGui.Text("Config File:")
    local changedConfigPath, newConfigPath = ImGui.InputText("##configpath", ConfigPath or "", 256)
    if changedConfigPath then
        ConfigPath = newConfigPath
    end
    ImGui.SameLine()
    if ImGui.Button("Save") then
        Safe("SaveConfig", SaveConfig, ConfigPath)
    end
    ImGui.SameLine()
    if ImGui.Button("Load") then
        Safe("LoadConfig", LoadConfig, ConfigPath)
    end
    ImGui.SameLine()
    if ImGui.Button("Defaults") then
        Safe("ResetDefaults", ResetDefaults)
    end
    ImGui.Separator()
    if ImGui.BeginTabBar("MainTabs") then
        if ImGui.BeginTabItem("HOME") then
            ImGui.Text("Anti Lag & FPS Settings")
            local changedAntiLag, newAntiLag = ImGui.Checkbox("AntiLag (Reduce Lag)", AntiLag == nil and false or AntiLag)
            if changedAntiLag then
                AntiLag = newAntiLag
                ActiveLag()
            end
            if ImGui.Button("15 FPS") then
                SafeFPS(15)
            end
            ImGui.SameLine()
            if ImGui.Button("20 FPS") then
                SafeFPS(20)
            end
            ImGui.SameLine()
            if ImGui.Button("30 FPS") then
                SafeFPS(30)
            end
            ImGui.SameLine()
            if ImGui.Button("60 FPS") then
                SafeFPS(60)
            end
            ImGui.Separator()
            ImGui.Text("Start / Stop Script")
            if ImGui.Button("Start PTHT") then
                if not ScriptRunning then
                    if not EnsurePlatform(true) then
                    elseif not BypassReady() then
                    elseif ThreadAlive and (os and os.time() or 0) - (ThreadAliveSince or 0) < 30 then
                        TextOverlay("`9Previous run is still stopping, please wait a moment...")
                    else
                        StopRequested = false
                        ScriptRunning = true
                        Safe("ApplyGUI", ApplyGUI)
                        RunToken = RunToken + 1
                        local currentToken = RunToken
                        ThreadAlive = true
                        ThreadAliveSince = os and os.time() or 0
                        RunThread(function()
                            local okRun, errRun = pcall(StartPTHT, currentToken)
                            ThreadAlive = false
                            if not okRun then
                                Log("`4PTHT crashed: " .. tostring(errRun))
                                TextOverlay("`4PTHT crashed, check console")
                            end
                            if RunToken == currentToken then
                                ScriptRunning = false
                                Log("`9PTHT stopped.")
                            end
                        end)
                    end
                else
                    TextOverlay("`9Script already running")
                end
            end
            ImGui.SameLine()
            if ImGui.Button("Stop PTHT") then
                if ScriptRunning then
                    ScriptRunning = false
                    StopRequested = true
                    RunToken = RunToken + 1
                    RemoveHooks()
                    if PasangBlokirSB then
                        PasangBlokirSB()
                    end
                    AddHook("OnDraw", "PTHT_GUI", PTHT_GUI)
                    Log("`4Stop requested! PTHT stopped (staying in the world).")
                    TextOverlay("`4PTHT stopped")
                else
                    TextOverlay("`9Script not running")
                end
            end
            ImGui.Text("Status: " .. ((ScriptRunning) and "Running" or "Stopped"))
            ImGui.Text("Config path: " .. tostring(ConfigPath))
            ImGui.Text(("PlantY: %s    MagCount: %s"):format(tostring(PlantY or "-"), tostring(type(Mag) == "table" and #Mag or 0)))
            ImGui.EndTabItem()
        end
        if ImGui.BeginTabItem("FARM") then
            ImGui.Text("Tree Setting")
            local changedSeedID, newSeedID = ImGui.InputInt("Tree ID", SeedID or PotSeedID)
            if changedSeedID then
                SeedID = newSeedID
            end
            ImGui.Text("Item name: " .. GetItemNameById(SeedID))
            if ImGui.Button("Update Tree ID (Pot Seeds)") then
                Safe("UpdateTreeID", UpdateTreeID)
            end
            ImGui.Separator()
            ImGui.Text("Background Setting")
            local changedBackgroundID, newBackgroundID = ImGui.InputInt("Background ID", BackgroundID or 0)
            if changedBackgroundID then
                BackgroundID = newBackgroundID
            end
            ImGui.Separator()
            ImGui.Text("Mode Magplant")
            local changedAutoRemote, newAutoRemote = ImGui.Checkbox("Auto Magplant Remote", AutoRemote == nil and false or AutoRemote)
            if changedAutoRemote then
                AutoRemote = newAutoRemote
                CheckRemote = AutoRemote and 1 or 0
            end
            ImGui.Separator()
            ImGui.Text("Positions")
            local changedPlantY, newPlantY = ImGui.InputInt("Plant Y", PlantY or 0)
            if changedPlantY then
                PlantY = math.max(0, newPlantY)
            end
            if ImGui.Button("Save PlantY from Current") then
                if GetLocal and GetLocal() and GetLocal().pos then
                    PlantY = GetLocal().pos.y // 32
                    TextOverlay("`2PlantY saved: " .. tostring(PlantY))
                else
                    TextOverlay("`4Can't access local pos")
                end
            end
            ImGui.EndTabItem()
        end
        if ImGui.BeginTabItem("TIMING") then
            ImGui.Text("PTHT Count & Timing")
            local changedStartCount, newStartCount = ImGui.InputInt("Start PTHT", StartCount or 0)
            if changedStartCount then
                StartCount = math.max(0, newStartCount)
                SprayUWS = StartCount
                PTHT = StartCount
            end
            local changedTotalPTHT, newTotalPTHT = ImGui.InputInt("Total PTHT", TotalPTHT or 0)
            if changedTotalPTHT then
                TotalPTHT = math.max(0, newTotalPTHT)
            end
            local changedDelayPlant, newDelayPlant = ImGui.InputInt("Delay Plant (ms)", DelayPlant or 100)
            if changedDelayPlant then
                DelayPlant = math.max(0, newDelayPlant)
            end
            local changedDelayHarvest, newDelayHarvest = ImGui.InputInt("Delay Harvest (ms)", DelayHarvest or 250)
            if changedDelayHarvest then
                DelayHarvest = math.max(0, newDelayHarvest)
            end
            ImGui.Separator()
            ImGui.Text("FindPath Timing")
            local changedDelayPath, newDelayPath = ImGui.InputInt("Delay Path", DelayPath or 700)
            if changedDelayPath then
                DelayPath = math.max(0, newDelayPath)
            end
            local changedDelayLongPath, newDelayLongPath = ImGui.InputInt("Delay Long Path", DelayLongPath or 150)
            if changedDelayLongPath then
                DelayLongPath = math.max(0, newDelayLongPath)
            end
            local changedMaxRadius, newMaxRadius = ImGui.InputInt("Max Radius", MaxRadius or 10)
            if changedMaxRadius then
                MaxRadius = math.max(0, newMaxRadius)
            end
            ImGui.EndTabItem()
        end
        if ImGui.BeginTabItem("UWS") then
            ImGui.Text("2 ACC Setting")
            local changedMirrorPlant, newMirrorPlant = ImGui.Checkbox("Use Second Acc", MirrorPlant == nil and false or MirrorPlant)
            if changedMirrorPlant then
                MirrorPlant = newMirrorPlant
                UseUWS = false
            end
            ImGui.Separator()
            ImGui.Text("UWS Setting")
            local changedUseUWS, newUseUWS = ImGui.Checkbox("Use UWS", UseUWS == nil and false or UseUWS)
            if changedUseUWS then
                UseUWS = newUseUWS
            end
            local changedDelayUWS, newDelayUWS = ImGui.InputInt("Delay UWS (ms)", DelayUWS or 10500)
            if changedDelayUWS then
                DelayUWS = math.max(0, newDelayUWS)
            end
            ImGui.Separator()
            ImGui.Text("Auto Take UWS Setting")
            local changedTakeUWS, newTakeUWS = ImGui.Checkbox("Auto Take UWS", TakeUWS == nil and false or TakeUWS)
            if changedTakeUWS then
                TakeUWS = newTakeUWS
            end
            local changedUseVending, newUseVending = ImGui.Checkbox("Use Vending", UseVending == nil and false or UseVending)
            if changedUseVending then
                UseVending = newUseVending
            end
            local changedVendingX, newVendingX = ImGui.InputInt("VendingX", VendingX or 0)
            if changedVendingX then
                VendingX = math.max(0, newVendingX)
            end
            local changedVendingY, newVendingY = ImGui.InputInt("VendingY", VendingY or 0)
            if changedVendingY then
                VendingY = math.max(0, newVendingY)
            end
            if ImGui.Button("Save Vending Position from Current") then
                if GetLocal and GetLocal() and GetLocal().pos then
                    VendingX = GetLocal().pos.x // 32
                    VendingY = GetLocal().pos.y // 32
                    TextOverlay("`2Successfully saved current position")
                else
                    TextOverlay("`4Can't access local pos")
                end
            end
            ImGui.EndTabItem()
        end
        if ImGui.BeginTabItem("OTHER") then
            ImGui.Text("Auto Respawn Setting (With CheckPoint XY Coordinat) (note: turn off modfly)")
            local changedAutoRespawn, newAutoRespawn = ImGui.Checkbox("Auto Respawn (respawn after use uws)", AutoRespawn == nil and false or AutoRespawn)
            if changedAutoRespawn then
                AutoRespawn = newAutoRespawn
            end
            local changedPointX, newPointX = ImGui.InputInt("PointX", PointX or 0)
            if changedPointX then
                PointX = math.max(0, newPointX)
            end
            local changedPointY, newPointY = ImGui.InputInt("PointY", PointY or 0)
            if changedPointY then
                PointY = math.max(0, newPointY)
            end
            if ImGui.Button("Save CheckPoint Position from Current") then
                if GetLocal and GetLocal() and GetLocal().pos then
                    PointX = GetLocal().pos.x // 32
                    PointY = GetLocal().pos.y // 32
                    TextOverlay("`2Successfully saved current position")
                else
                    TextOverlay("`4Can't access local pos")
                end
            end
            ImGui.Separator()
            ImGui.Text("Max Miss Tree (skipping tree planted)")
            ImGui.Text("Recommended MissTree : 500")
            local changedMissTree, newMissTree = ImGui.InputInt("Max Miss Tree", MissTree or 500)
            if changedMissTree then
                MissTree = math.max(0, newMissTree)
            end
            ImGui.Separator()
            ImGui.Text("Auto Consume Clover / Songpyeon")
            local changedConsumeLucky, newConsumeLucky = ImGui.Checkbox("Auto Consume Lucky", ConsumeLucky == nil and false or ConsumeLucky)
            if changedConsumeLucky then
                ConsumeLucky = newConsumeLucky
            end
            ImGui.Separator()
            ImGui.Text("Setting Hand")
            local changedUseMRAY, newUseMRAY = ImGui.Checkbox("Use MRAY", UseMRAY == nil and true or UseMRAY)
            if changedUseMRAY then
                UseMRAY = newUseMRAY
                PlantFar = UseMRAY and 10 or 1
            end
            ImGui.Separator()
            ImGui.Text("Optional Setting")
            local changedBlockSB, newBlockSB = ImGui.Checkbox("Block SDB & SB", BlockSB == true)
            if changedBlockSB then
                BlockSB = newBlockSB
                PasangBlokirSB()
                RunThread(function()
                    SafeSend(2, "action|input\n|text|/radio")
                end)
            end
            local changedLonely, newLonely = ImGui.Checkbox("Auto Lonely", Lonely == nil and false or Lonely)
            if changedLonely then
                Lonely = newLonely
                CheckLonely = (Lonely and 1) or 0
            end
            local changedAutoBuyCheats, newAutoBuyCheats = ImGui.Checkbox("Auto Buy Cheats", AutoBuyCheats == nil and true or AutoBuyCheats)
            if changedAutoBuyCheats then
                AutoBuyCheats = newAutoBuyCheats
            end
            ImGui.EndTabItem()
        end
        if ImGui.BeginTabItem("WEBHOOK") then
            ImGui.Text("Webhook Setting")
            local changedWebhookPTHT, newWebhookPTHT = ImGui.Checkbox("Enable Webhook", WebhookPTHT == nil and true or WebhookPTHT)
            if changedWebhookPTHT then
                WebhookPTHT = newWebhookPTHT
            end
            local changedWebhookReconnect, newWebhookReconnect = ImGui.Checkbox("Webhook Reconnect", WebhookReconnect == nil and false or WebhookReconnect)
            if changedWebhookReconnect then
                WebhookReconnect = newWebhookReconnect
            end
            local changedWebhookUrl, newWebhookUrl = ImGui.InputText("Webhook URL", WebhookUrl or '', 256)
            if changedWebhookUrl then
                WebhookUrl = newWebhookUrl
            end
            if ImGui.Button("Test Webhook") then
                Log("Mengirim tes webhook...")
                SendWebhook(WebhookUrl, "{\"content\":\"[CZG PTHT] Tes webhook berhasil\"}")
            end
            ImGui.EndTabItem()
        end
        ImGui.EndTabBar()
    end
    ImGui.End()
    PopTheme(theme)
end
AddHook("OnDraw", "PTHT_GUI", PTHT_GUI)
EnsurePlatform(true)
LoadConfig(ConfigPath)

function PasangBlokirSB()
    pcall(AddHook, "onvariant", "CZG_BlockSB", function(innerarg1)
        local innertemp0, innertemp1, innertemp2, innertemp3, innertemp4, innervalue2
        if (((not BlockSB) or (innerarg1[0] ~= "OnConsoleMessage")) or ((type(innerarg1[1])) ~= "string")) then
            return false
        end
        innertemp1 = innerarg1[1]
        innertemp0 = (innertemp1.gsub(innertemp1, "`.", ""))
        innervalue2 = innertemp0.lower(innertemp0)
        innertemp2 = innervalue2
        innertemp3 = innervalue2
        innertemp4 = innervalue2
        return (((innertemp2.find(innertemp2, "[sb]", 1, true)) ~= nil) or (((innertemp3.find(innertemp3, "**", 1, true)) ~= nil) and ((innertemp4.find(innertemp4, "from", 1, true)) ~= nil)))
    end)
end

PasangBlokirSB()

end
-- ===== AKHIR CZG PTHT =====


-- ===== SCRIPT BAWAAN: CZG SB (isi asli, tidak diubah) =====
local function runSB()
myLink = ""
discordID = ""
wback = "EXIT"
txt = ''
Lonely = false
Ignore = false
Buycheat = true
BackPos = false
wrld = GetWorld().name or "Not In World."
Run = false
cnt = 0
cntSB = 20
totGems = 0
totBgems = 0
sig = false
bHere = false
gHere = false
autoMod = false
autoMVP = false
gui = true
notFulltxt = true
useWH = true
menunggu, balasan = false, {}
konfirmasi, gagal = 0, 0
pingId, infoCD = 0, 0
EMO_MEGA = "<:megaphone:1585909338466422886>"
EMO_BGEMS = "<:bgems:1585907736825307167>"
hideWrench = 0
jedaSB, lastSB, sibuk = 3, 0, false
useTime, jam, menit, endAt, lastTotal = false, 1, 0, 0, 20
spamOn, spamText, spamDelay, spamId = false, '', 8, 0

function SendWH(url, payload)
    if not useWH or not url:find("discord.com/api/webhooks") then
        return
    end
    MakeRequest(url, "POST", { ["Content-Type"] = "application/json" }, payload)
end

function fmtGems(amount)
    if amount >= 1000000 then
        return string.format("%.1fM", amount / 1000000)
    elseif amount >= 1000 then
        return string.format("%.1fk", amount / 1000)
    end
    return tostring(amount)
end

function sz(playerName)
    return playerName:gsub("Dr%.", "")
        :gsub("``", "")
        :gsub("`.", "")
        :gsub("@", "")
        :gsub(" of Legend", "")
        :gsub("%[BOOST%]", "")
        :gsub("%[ELITE%]", "")
        :gsub("`w", "")
end

function sb()
    local suffix = "."
    SendPacket(2, "action|input\n|text|/sb " .. txt .. suffix)
    Sleep(1250)
end

function wrenchMe()
    hideWrench = os.time() + 5
    SendPacket(2, "action|wrench\n|netid|" .. GetLocal().netid)
end

function cheaton()
    Lonelys = Lonely and 1 or 0
    Ignores = Ignore and 1 or 0
    Sleep(1200)
    SendPacket(2, "action|dialog_return\ndialog_name|cheats\ncheck_gems|1"
        .. "\ncheck_lonely|" .. Lonelys
        .. "\ncheck_ignoreo|" .. Ignores
        .. "\ncheck_ignoref|" .. Ignores)
    Sleep(1200)
end

function cheatoff()
    Sleep(1200)
    SendPacket(2, "action|dialog_return\ndialog_name|cheats\ncheck_autofarm|0\ncheck_bfg|0\ncheck_gems|1\ncheck_lonely|0\ncheck_ignoreo|0\ncheck_ignoref|0\n")
    Sleep(1200)
end

function boughtcheat()
    SendPacket(2, "action|dialog_return\ndialog_name|buycheat")
    Sleep(1200)
end

function ping()
    pingId = pingId + 1
    local activePing = pingId
    local lastCheck = os.time()

    RunThread(function()
        while Run and activePing == pingId do
            Sleep(500)
            if GetWorld() ~= nil then
                if Run and (cnt >= cntSB or (useTime and os.time() >= endAt)) then
                    Sleep(6000)
                    x("`2Target tembus, beres-beres dulu~")
                    Run, canSB = false, false
                    x("`9[`5CZG SB`9] `2Kelar juga! `wUdah `c" .. cnt
                        .. "x `wkali SB. Makasih ya, `##CHEZEKUxGANG")
                    Sleep(800)
                    u("/Nick")
                    Sleep(700)
                    SendPacket(3, "action|join_request\nname|" .. wback .. "|\ninvitedWorld|0")
                    local summary = '{"content": "<@' .. discordID
                        .. '> <:megaphone:1585909338466422886> ALL SB TOTAL ' .. cnt .. 'X Is DONE!"}'
                    SendWH(myLink, summary)
                    error("Thank you for using the SC!")
                end

                if math.floor(GetLocal().pos.x / 32) ~= Posx
                    and math.floor(GetLocal().pos.y / 32) ~= Posy and Run and BackPos then
                    x("`1Moving to " .. Posx .. ", " .. Posy .. " !")
                    m(Posx, Posy)
                    Sleep(2000)
                end

                if Run and not sibuk and os.time() - lastCheck >= (AutoCheckCooldown and 10 or 30) then
                    lastCheck = os.time()
                    wrenchMe()
                end
            elseif Run then
                Sleep(700)
                if Blockconsole then
                    what = false
                end
                SendPacket(3, "action|join_request\nname|" .. wrld .. "|\ninvitedWorld|0")
                Sleep(7000)
                if not BackPos and GetWorld() ~= nil then
                    wrenchMe()
                end
            end
        end
    end)
end

function chg()
    if autoMod then
        u("/nick `#@" .. sz(GetLocal().name):match("%S+") .. "`c[" .. wrld .. "]")
    elseif autoMVP then
        u("/nick " .. sz(GetLocal().name):match("%S+") .. "x" .. wrld)
    end
end

function stop()
    Run = false
    if GetWorld() ~= nil then
        x("`9[`5CZG SB`9] `4Rehat dulu bentar ya~")
    end
end

function started()
    if GetWorld() == nil then
        x("`9[`5CZG SB`9] `4Eh, masuk world dulu dong.")
        return
    end

    wrld = GetWorld().name
    if Buycheat then
        RunThread(function() cheaton() end)
    else
        RunThread(function() wrenchMe() end)
    end

    if useTime then
        endAt = os.time() + jam * 3600 + menit * 60
        cnt, cntSB = 0, 99999
    elseif cntSB == 99999 then
        cntSB = lastTotal
    end

    lastSB, gagal = 0, 0
    Run = true
    x("`9[`5CZG SB`9] `2Oke gas, kita mulai SB-an!")
    ping()
    SendVariantList({ [0] = "OnTextOverlay", [1] = "`2Broadcast started!" })
end

function head(title)
    local visible = pcall(function()
        ImGui.TextColored(ImVec4(1, 0.8, 0.2, 1), title)
    end)
    if not visible then
        ImGui.Text(title)
    end
end

function input(label, current, maxLength)
    local changed, value = ImGui.InputText(label, current or "", maxLength)
    if changed then return value end
    return current
end

function check(label, current)
    local changed, value = ImGui.Checkbox(label, current or false)
    if changed then return value end
    return current
end

function number(label, current)
    local changed, value = ImGui.InputInt(label, current)
    if changed then return math.max(0, value) end
    return current
end

function toggleSpam()
    spamOn = not spamOn
    if not spamOn then return end

    spamId = spamId + 1
    local activeSpam = spamId
    RunThread(function()
        while spamOn and activeSpam == spamId do
            if spamText ~= "" then
                SendPacket(2, "action|input\n|text|" .. spamText)
            end
            Sleep(math.max(spamDelay, 4) * 1000)
        end
    end)
end

function mainMenu()
    head("---- DISCORD SETTING ----")
    local invite = "https://discord.gg/Kh4NXf5FE"
    if ImGui.Button("Copy Link Discord CZG") then
        local copied = pcall(function() ImGui.SetClipboardText(invite) end)
        x(copied and "`2Link Discord disalin" or "`4Tidak bisa menyalin, salin dari kolom di bawah")
    end
    ImGui.InputText("Discord", invite, 64)
    useWH = check("Use Webhook", useWH)
    if myLink:find("1585911623678165052", 1, true) then
        ImGui.Text("Laporan SB (nama, world, teks) dikirim ke CHEZEKU")
    end
    myLink = input("Webhook URL", myLink, 200)
    discordID = input("User ID", discordID, 32)

    head("---- BROADCAST SETTING ----")
    if ImGui.Button("Auto Copy From Sign") then
        CopySign = true
        x("`0Please wrench sign to copy text.")
    end
    txt = input("Text SB", txt, 256)

    head("---- SB TERPAKAI ----")
    local currency = bHere and "BGems" or gHere and "Gems" or "belum terdeteksi"
    ImGui.Text("Bayar pakai: " .. currency)
    ImGui.Text("Total Gems: " .. totGems)
    ImGui.Text("Total BGems: " .. totBgems)
    if ImGui.Button("Reset Total") then
        totGems, totBgems, bHere, gHere = 0, 0, false, false
    end

    head("---- TIME SETTING ----")
    useTime = check("Pakai Durasi Jam", useTime)
    if useTime then
        jam = number("Jam", jam)
        menit = number("Menit", menit)
        if Run then
            local left = math.max(endAt - os.time(), 0)
            ImGui.Text("Sisa: " .. math.floor(left / 3600) .. " jam " .. math.floor(left % 3600 / 60) .. " menit")
        end
    else
        cnt = number("Start SB", cnt)
        cntSB = number("Total SB", cntSB)
        if cntSB ~= 99999 then lastTotal = cntSB end
        local estimate = math.max(cntSB - cnt, 0) * math.max(jedaSB, 3)
        ImGui.Text("Estimasi: " .. math.floor(estimate / 60) .. " jam " .. estimate % 60 .. " menit")
    end
    jedaSB = number("Cooldown SB (menit)", jedaSB)

    head("---- WORLD SETTING ----")
    wback = input("Warp To World If Done SB", wback, 42)

    head("---- MODE & UTILITY ----")
    if ImGui.Button("BUY CHEAT") then
        RunThread(function() boughtcheat() end)
    end
    ImGui.SameLine()
    if ImGui.Button("Cheat On") then
        RunThread(function() cheaton() end)
    end
    ImGui.SameLine()
    if ImGui.Button("Cheat Off") then
        RunThread(function() cheatoff() end)
    end
    Buycheat = check("Auto Buy Cheats", Buycheat)
    AutoCheckCooldown = check("Safe SB (cek cooldown)", AutoCheckCooldown)
    Blockconsole = check("Block Console", Blockconsole)
    Lonely = check("Lonely Mode", Lonely)
    Ignore = check("Ignore Mode", Ignore)
    BackPos = check("Auto Back Position", BackPos)

    if ImGui.Button("Set AFK Pos") then
        Posx = math.floor(GetLocal().pos.x / 32)
        Posy = math.floor(GetLocal().pos.y / 32)
    end
    ImGui.SameLine()
    ImGui.Text("X = " .. Posx .. ", Y = " .. Posy)

    if ImGui.Button("Auto Ads (Mods)") then
        autoMVP, autoMod = false, true
        RunThread(function() chg() end)
    end
    ImGui.SameLine()
    if ImGui.Button("Auto Ads (MVP)") then
        autoMVP, autoMod = true, false
        RunThread(function() chg() end)
    end

    head("---- CHAT SPAMMER ----")
    if ImGui.Button(spamOn and "STOP SPAMMING" or "START SPAMMING") then
        toggleSpam()
    end
    spamText = input("Message", spamText, 120)
    spamDelay = number("Delay (s)", spamDelay)
    ImGui.Separator()

    if ImGui.Button("START") and not Run
        and ((useTime and jam * 60 + menit > 0) or (not useTime and cntSB > 0)) then
        RunThread(function() started() end)
    end
    ImGui.SameLine()
    if ImGui.Button("STOP") and Run then
        RunThread(function() stop() end)
    end
end

function GUI()
    if not gui then return end
    if ImGui.Begin("HELPER SB - CHEZEKU") and ImGui.BeginTabBar("tabs") then
        if ImGui.BeginTabItem("Main Menu") then
            mainMenu()
            ImGui.EndTabItem()
        end
        if ImGui.BeginTabItem("Status Log") then
            ImGui.Text("Status: " .. (Run and "Berjalan" or "Berhenti"))
            ImGui.Text("SB: " .. cnt .. "/" .. cntSB)
            ImGui.Text("World: " .. wrld)
            ImGui.EndTabItem()
        end
        if ImGui.BeginTabItem("Lifetime Stats") then
            ImGui.Text("Gems terpakai: " .. fmtGems(totGems))
            ImGui.Text("BGems terpakai: " .. fmtGems(totBgems))
            ImGui.EndTabItem()
        end
        ImGui.EndTabBar()
    end
    ImGui.End()
end

AddHook("OnDraw", "Main", GUI)
opening = [[set_default_color||
add_label_with_icon|big|`oWelcome|left|2480|
add_textbox|   `oThanks for Using CZG SB|
add_spacer|small|
add_space|big|
add_url_button||`eDiscord CZG|NOFLAGS|https://discord.gg/Kh4NXf5FE|Join Discord CZG?|0|0|
add_textbox|`bCZG SB - CHEZEKUxGANG|
end_dialog|c|Exit|
add_quick_exit||]]

function x(message)
    SendVariantList({ [0] = "OnTextOverlay", [1] = message })
    LogToConsole(message)
end

function u(message)
    SendPacket(2, "action|input\n|text|" .. message)
    Sleep(1600)
end

Posx = math.floor(GetLocal().pos.x / 32)
Posy = math.floor(GetLocal().pos.y / 32)
x("`9[`5CZG SB`9] `2Halo gaes, CZG SB udah standby nih~")
RunThread(function() cheatoff() end)

AddHook("onvariant", "sb", function(var)
    if menunggu and var[0] == "OnConsoleMessage" then
        local m = tostring(var[1]):gsub("`.", "")
        table.insert(balasan, m)
        if #balasan > 4 then
            table.remove(balasan, 1)
        end
    end
    if var[0] == "OnSDBroadcast" then
        SendPacket(2, "action|input\n|text|/radio")
        return true
    elseif var[0] == "OnDialogRequest" and var[1]:find("Sign") and CopySign then
        txt = var[1]:match("display_text||(.+)|128|") or ""
        x("`0Scanning Sign")
        if #("..txt..") <= 116 then
            notFulltxt = true
            x("Successfully Copy Sign.")
        else
            notFulltxt = false
            x("`4Text SB is full! Tag Will be disabled.")
        end
        CopySign = false
        return true
    elseif var[0] == "OnConsoleMessage" and Blockconsole and what and not var[1]:find("sent.") then
        return true
    elseif var[0] == "OnConsoleMessage" and var[1]:find("from") and Blockconsole and not var[1]:find("sent.") then
        return true
    elseif var[0] == "OnConsoleMessage" and var[1]:find("World Locked") then
        if not Run then
            return
        end
        if var[1]:find(wrld) then
            if Blockconsole then
                what = true
            end
            x("`2Success Rejoin World!")
        else
            if Blockconsole then
                what = false
            end
            x("`4Invalid World! Trying Rejoin World...")
            SendPacket(3, "action|join_request\nname|" .. wrld .. "|\ninvitedWorld|0")
        end
    elseif var[0] == "OnConsoleMessage" and var[1]:find("sent.") then
        local plain = var[1]:gsub("`.", ""):gsub("(%d)[,%.](%d)", "%1%2")
        if plain:find("Black Gems") then
            totBgems = totBgems + (tonumber(plain:match("(%d+) Black Gems")) or(0))
            bHere, gHere = true, false
        else
            totGems = totGems + (tonumber(plain:match("(%d+) Gems")) or(0))
            gHere, bHere = true, false
        end
        sig = false
        konfirmasi = konfirmasi + 1
    elseif var[0] == "OnConsoleMessage" and var[1]:find("`oYou can annoy with broadcasts again!") then
        canSB = true
        RunThread(function() bloo() end)
    elseif var[0] == "OnConsoleMessage" and var[1]:find("boringness.") then
        RunThread(function() boughtcheat() end)
    elseif var[0] == "OnConsoleMessage" and var[1]:find("Cheater") then
        RunThread(function() cheaton() end)
    elseif type(var[1]) == "string" and var[1]:find("backpack slots.") then
        local sembunyi = os.time() <= hideWrench
        if not Run then
            return sembunyi
        end
        if var[1]:find("Megaphone!") then
            canSB = false
            if not Blockconsole and os.time()-infoCD >= 60 then
                infoCD = os.time()
                x("`9Sabar, masih cooldown `b[`2" .. cnt .. "/" .. cntSB .. "`b]")
            end
        else
            canSB = true
            x("`2Cooldown kelar, sikat! `b[`2" .. cnt .. "/" .. cntSB .. "`b]")
            RunThread(function() bloo() end)
        end
        if Buycheat then
            if var[1]:find("Cheater") then
                return sembunyi
            else
                RunThread(function() boughtcheat() end)
            end
            return true
        end
        if sembunyi then
            return true
        end
    end
    return false
end)

function jsonAman(text)
    local clean = (text or ""):gsub("`.", "")
        :gsub("\\", "\\\\")
        :gsub('"', '\\"')
        :gsub("[\r\n]+", " ")
    return clean
end

function WH()
    local playerName = sz(GetLocal().name):match("%S+")
    local mention = "<@" .. discordID .. ">"
    local amount = bHere and totBgems or totGems
    local gemIcon = bHere and EMO_BGEMS or "<:gems:1585263472374063166>"
    local formattedAmount = gemIcon .. " " .. fmtGems(amount)
    local estimatedMinutes = ((cntSB - cnt) * 3) % 360
    local currencyLabel = bHere and (EMO_BGEMS .. " Total BGems") or "<:gems:1585263472374063166> Total Gems"
    local payload = string.format([=[{
"embeds": [{
"title": "CZG SUPER BROADCAST",
"description": "%s **SB berhasil dikirim** <:clover:1585263167473189015> <:songpeypon:1585263227267457034>",
"fields": [
{ "name": "<:penjudi:1585263501264552046> Player Name", "value": "%s\n%s", "inline": false },
{ "name": "%s", "value": "%s", "inline": true },
{ "name": "<:magplant:1585263425897111705> World Name", "value": "%s", "inline": true },
{ "name": "%s Broadcast Sending", "value": "%s / %s", "inline": true },
{ "name": "<:antidote:1585263250281599067> Text Broadcast", "value": "```\n%s\n```", "inline": false },
{ "name": "<:jamer:1585263362214727701> Broadcast Time!", "value": ":timer: ETA: %s minutes", "inline": false }
],
"color": 14177041,
"thumbnail": {
"url": "https://i.ibb.co/DgGWYf1b/IMG-20261223-WA0002.jpg"
}
}]
}]=],
        EMO_MEGA, playerName, mention, currencyLabel, formattedAmount, wrld,
        EMO_MEGA, cnt, cntSB, jsonAman(txt), estimatedMinutes)
    SendWH(myLink, payload)
end

function GoPath(packetType, state, value, tileX, tileY)
    if GetWorld() == nil then return end
    local packet = {
        type = packetType,
        state = state,
        value = value,
        px = tileX,
        py = tileY,
        x = tileX * 32,
        y = tileY * 32
    }
    SendPacketRaw(false, packet)
    if packetType == nil then
        local position = { x = tileX * 32, y = tileY * 32 }
        SendVariantList({ [0] = "OnSetPos", [1] = position }, GetLocal().netid)
    end
end

function m(targetX, targetY)
    if GetWorld() == nil then return end
    iX = math.floor(GetLocal().pos.x / 32)
    iY = math.floor(GetLocal().pos.y / 32)
    DistX, DistY = targetX - iX, targetY - iY

    local function move(dx, dy, distance)
        if math.abs(distance) <= 1 then return end
        local direction = distance > 0 and 1 or -1
        for tile = 1, math.floor(math.abs(distance)) do
            iX, iY = iX + dx * direction, iY + dy * direction
            GoPath(3, 1, 0, iX, iY)
            GoPath(nil, nil, nil, iX, iY)
            Sleep(100)
        end
    end

    move(0, 1, DistY)
    move(1, 0, DistX)
    if not Path then
        LogToConsole("`9No Path Found!")
    end
    iX, iY = targetX, targetY
    FindPath(targetX, targetY, 550)
end

function kirimSB()
    if not (Run and canSB and cnt < cntSB and GetWorld() ~= nil) then
        return
    end

    canSB = false
    local previous = konfirmasi
    balasan, menunggu = {}, true
    sb()
    local attempts = 0
    while konfirmasi == previous and attempts < 20 do
        Sleep(500)
        attempts = attempts + 1
    end
    menunggu = false

    if konfirmasi == previous then
        gagal = gagal + 1
        lastSB = os.time()
        if #balasan == 0 then
            LogToConsole("`6Tidak ada balasan server")
        end
        for _, response in ipairs(balasan) do
            LogToConsole("`6Balasan: " .. response)
        end
        x("`4Waduh, SB-nya belum masuk (" .. gagal .. "/3)")
        if gagal >= 3 then
            Run = false
            x("`4Distop dulu ya, cek cooldown atau saldo.")
        end
        return
    end

    gagal = 0
    cnt = cnt + 1
    local cost = bHere and ("`4" .. fmtGems(totBgems) .. " BGems")
        or ("`c" .. fmtGems(totGems) .. " Gems")
    x("`9[`5CZG SB`9] `wSB ke-`2" .. cnt .. "`w/`2" .. cntSB .. " `wudah meluncur! " .. cost)
    WH()
end

function bloo()
    if sibuk then return end
    sibuk = true
    while Run and os.time() < lastSB + jedaSB * 60 do
        Sleep(500)
    end
    local previousCount = cnt
    kirimSB()
    if cnt > previousCount then
        lastSB = os.time()
    end
    sibuk = false
end

end
-- ===== AKHIR CZG SB =====


-- ===== SCRIPT BAWAAN: CZG PNB (isi asli, tidak diubah) =====
local function runPNB()

function TextOverlay(message)
    SendVariantList({ [0] = "OnTextOverlay", [1] = message })
end

function Log(message)
    LogToConsole("`9[CZG PNB]`1 " .. tostring(message))
end

local lastMessages = {}

function LogOnce(key, message)
    if lastMessages[key] ~= message then
        lastMessages[key] = message
        Log(message)
    end
end

function ResetLogOnce(key)
    lastMessages[key] = nil
end
local lastLogTime = {}

function LogEvery(key, interval, message)
    local now = os and os.time() or 0
    if now - (lastLogTime[key] or -999999) >= interval then
        lastLogTime[key] = now
        Log(message)
    end
end

local function toint(value)
    return math.floor(tonumber(value or 0) or 0)
end

local function pick(value, fallback)
    if value ~= nil then
        return value
    end
    return fallback
end

function Safe(label, callback, ...)
    local ok, result = pcall(callback, ...)
    if not ok then
        Log(("`4" .. ((tostring(label)) .. (" error: " .. (tostring(result))))))
        pcall(TextOverlay, ("`4" .. ((tostring(label)) .. " error, check console")))
    end
    return ok
end

function SafeChange(name, value)
    local ok = pcall(ChangeValue, name, value)
    if not ok then
        Log(("`4ChangeValue failed: " .. (tostring(name))))
    end
end

function SafeFPS(limit)
    if (type(SetFPSLimit)) == "function" then
        SetFPSLimit(limit)
        Log(("FPS limit set to " .. (tostring(limit))))
    else
        TextOverlay("`4SetFPSLimit is not available in this Bothax version")
    end
end

function MyTile()
    local player = GetLocal()
    if (not player) or not player.pos then
        return nil, nil
    end
    return (math.floor((player.pos.x / 32))), math.floor((player.pos.y / 32))
end

function GetGems()
    local ok, gems = pcall(function()
        local getInfo = (GetPlayerInfo or GetPlayerItems)
        local info = (getInfo and (getInfo()))
        return ((info and info.gems) or 0)
    end)
    return ((ok and (tonumber(gems))) or 0)
end
Nick = Nick or "Unknown"
WorldName = WorldName or "Unknown"
StartTime = StartTime or (os and os.time() or 0)
Now = Now or 1
RunToken = RunToken or 0
ConsumableRetryAt = ConsumableRetryAt or 0
PASSED_BLOCKS = PASSED_BLOCKS or {}
FAILED_BLOCKS = FAILED_BLOCKS or {}
Android = Android == nil and false or Android
Windows = Windows == nil and false or Windows
BackgroundID = BackgroundID or 12840
TakeMagFromBehind = TakeMagFromBehind == nil and true or TakeMagFromBehind
VerticalPNB = VerticalPNB == nil and false or VerticalPNB
pnbX = tonumber(pnbX) or 0
pnbY = tonumber(pnbY) or 0
TelX = tonumber(TelX) or 0
TelY = tonumber(TelY) or 0
AutoBuff = AutoBuff == nil and false or AutoBuff
AutoRemote = AutoRemote == nil and false or AutoRemote
ConsumeArroz = ConsumeArroz == nil and false or ConsumeArroz
ConsumeClover = ConsumeClover == nil and false or ConsumeClover
ConsumeSongpyeon = ConsumeSongpyeon == nil and false or ConsumeSongpyeon
AutoBuyWL = AutoBuyWL == nil and false or AutoBuyWL
ConvertBGL = ConvertBGL == nil and false or ConvertBGL
ConvertDLBGL = ConvertDLBGL == nil and false or ConvertDLBGL
AutoDonate = AutoDonate == nil and false or AutoDonate
DonateX = DonateX or 0
DonateY = DonateY or 0
MaxGems = MaxGems or 400000
DelayTake = DelayTake or 1000
WorldConsume = "KASINO"
TakeConsumable = TakeConsumable == nil and false or TakeConsumable
AutoBuyConsumables = AutoBuyConsumables == nil and false or AutoBuyConsumables
MaxPrice = MaxPrice or 10
BuyAmount = BuyAmount or 200
AutoBuyCheats = AutoBuyCheats == nil and true or AutoBuyCheats
WebhookPNB = true
WebhookReconnect = true
WebhookUrl = ""
WebhookAPIVersion = WebhookAPIVersion or nil
DelayWebhook = DelayWebhook or 5
IgnoreOther = IgnoreOther == nil and false or IgnoreOther
MirrorPNB = MirrorPNB == nil and false or MirrorPNB
PublicPNB = PublicPNB == nil and false or PublicPNB
BypassPaywall = BypassPaywall == nil and false or BypassPaywall
BypassWayBlock = BypassWayBlock == nil and false or BypassWayBlock
BypassLogin = BypassLogin == nil and false or BypassLogin
SuckBgems = SuckBgems == nil and false or SuckBgems
NoGemsDrop = NoGemsDrop == nil and true or false or NoGemsDrop
AntiLag = AntiLag == nil and false or AntiLag

function inv(itemId)
    local inventory = ((GetInventory()) or {})
    for index, item in pairs(inventory) do
        if item.id == itemId then
            return item.amount
        end
    end
    return 0
end

function obj(itemId)
    local total = 0
    local objects = GetObjectList() or {}
    for index, object in pairs(objects) do
        if object.id == itemId then
            total = total + object.amount
        end
    end
    return total
end

local function SafeItemId(itemName)
    local ok, info = pcall(GetItemInfo, itemName)
    if (ok and info) and info.id then
        return info.id
    end
    return nil
end
PGemsID = SafeItemId("Pink Gemstone")
BGemsID = SafeItemId("Infinity Gems")
PGems = pcall(obj) and obj(PGemsID) or 0
BGems = pcall(obj) and obj(BGemsID) or 0
Songpyeon = pcall(inv) and inv(1056) or 0
Clover = pcall(inv) and inv(528) or 0
Arroz = pcall(inv) and inv(4604) or 0
BLK = pcall(inv) and inv(11550) or 0
BGL = pcall(inv) and inv(7188) or 0
DL = pcall(inv) and inv(1796) or 0
TotalLocks = tonumber(BLK .. BGL .. DL)
LockBefore = TotalLocks
BGemsBefore = BGems

function GetMag(maxX, maxY)
    local positions = {}
    local inspectTile
    inspectTile = function(tileX, tileY)
        local tile = GetTile(tileX, tileY)
        if (tile and (tile.fg == 5638)) and (tile.bg == BackgroundID) then
            table.insert(positions, { x = tileX, y = tileY })
        end
    end
    if TakeMagFromBehind then
        for row = maxY, 0, -1 do
            for col = maxX, 0, -1 do
                inspectTile(col, row)
            end
        end
    else
        for y = 0, maxY, 1 do
            for x = 0, maxX, 1 do
                inspectTile(x, y)
            end
        end
    end
    return positions
end

function FindTPVertical(tileX, tileY)
    SendPacketRaw(false, { state = 32, x = tileX * 32 - 1, y = tileY * 32 - 1, px = -1, py = -1 })
end

function FindTPLeft(tileX, tileY)
    SendPacketRaw(false, { state = 48, x = tileX * 32, y = tileY * 32, px = tileX, py = tileY })
end

function CheatTurnOff()
    SendPacket(
        2,
        (
            "action|dialog_return\ndialog_name|cheats\ncheck_autofarm|0\ncheck_bfg|0\ncheck_gems|1\n\ncheck_lonely|"
            .. (CheckIgnore .. ("\ncheck_ignoreo|" .. (CheckIgnore .. ("\ncheck_ignoref|" .. CheckIgnore))))
        )
    )
end

function CheatTurnOn()
    SendPacket(
        2,
        (
            "action|dialog_return\ndialog_name|cheats\ncheck_autofarm|1\ncheck_bfg|1\ncheck_autobuff|"
            .. (
                CheckBuff
                .. (
                    "\ncheck_autoremote|"
                    .. (
                        CheckRemote
                        .. (
                            "\ncheck_gems|"
                            .. (
                                CheckGems
                                .. (
                                    "\ncheck_lonely|"
                                    .. (
                                        CheckIgnore
                                        .. ("\ncheck_ignoreo|" .. (CheckIgnore .. ("\ncheck_ignoref|" .. CheckIgnore)))
                                    )
                                )
                            )
                        )
                    )
                )
            )
        )
    )
end

function ActiveLag()
    if AntiLag then
        SafeChange("[C] No render name", true)
        SafeChange("[C] No render particle", true)
        SafeChange("[C] No render shadow", true)
        SafeChange("[C] No render world", true)
        SafeChange("[C] No render object", true)
        SafeChange("[C] No render player", true)
    else
        SafeChange("[C] No render name", false)
        SafeChange("[C] No render particle", false)
        SafeChange("[C] No render shadow", false)
        SafeChange("[C] No render world", false)
        SafeChange("[C] No render object", false)
        SafeChange("[C] No render player", false)
    end
end
Mag = Mag or {}
if GetWorld() ~= nil then
    pcall(function()
        if GetTile(209, 0) then
            Mag = GetMag(209, 209)
        elseif GetTile(199, 0) then
            Mag = GetMag(199, 199)
        elseif GetTile(149, 0) then
            Mag = GetMag(149, 149)
        elseif GetTile(99, 0) then
            Mag = GetMag(99, 59)
        elseif GetTile(29, 0) then
            Mag = GetMag(29, 29)
        end
    end)
end

function wrenchMe()
    local player = GetLocal()
    if not player then
        return
    end
    SendPacket(2, ("action|wrench\n|netid|" .. player.netid))
end

function Wrench(tileX, tileY)
    SendPacketRaw(false, {
        type = 3,
        state = 32,
        value = 32,
        px = tileX,
        py = tileY,
        x = tileX * 32,
        y = tileY * 32,
    })
end

local function MakeRequestLegacy(url, payload, timeoutMs)
    local ok, result = pcall(MakeRequest, url, "POST", { ["Content-Type"] = "application/json" }, payload, timeoutMs)
    if not ok then
        return false, result
    end
    return true
end

local function MakeRequestNew(url, payload, timeoutMs)
    local timeoutSeconds = math.max(1, math.ceil((((tonumber(timeoutMs)) or 8000) / 1000)))
    local ok, result = pcall(
        MakeRequest,
        url,
        { ["Content-Type"] = "application/json" },
        payload,
        { method = "POST", timeout = timeoutSeconds, follow = true }
    )
    if not ok then
        return false, result
    end
    return true
end

function SendWebhook(url, payload, timeout)
    if not url or url == "" then
        return
    end
    local timeoutMs = timeout or WebhookTimeout or 8000
    RunThread(function()
        local order
        if WebhookAPIVersion == "new" then
            order = { "new", "legacy" }
        else
            order = { "legacy", "new" }
        end
        local last_err = nil
        for _, ver in ipairs(order) do
            local fn = (ver == "new") and MakeRequestNew or MakeRequestLegacy
            local ok, err = fn(url, payload, timeoutMs)
            if ok then
                if WebhookAPIVersion ~= ver then
                    WebhookAPIVersion = ver
                    Log("Webhook API detected: " .. ver)
                end
                return
            end
            last_err = err
            Log("Webhook API " .. ver .. " failed, trying fallback... (" .. tostring(err) .. ")")
        end
        Log("Webhook request failed (legacy & new): " .. tostring(last_err))
    end)
end

function CheckTime()
    if not os then
        return
    end
    local pCMCYYHYN5R = os.time()
    local lEu5vyX_C65 = (tonumber(DelayWebhook) or 5) * 60
    if pCMCYYHYN5R - (LastTime or 0) >= lEu5vyX_C65 and GetWorld() ~= nil and GetRemote and WebhookPNB then
        Log("Sending PNB status webhook...")
        Safe("SendInfoPNB", SendInfoPNB)
        Sleep(1000)
        LastTime = pCMCYYHYN5R
    end
end

function GoPath(pov1iJHBnLpK06JI9, Y9CNomEagk_68Dll, zuEOj3AH95x45, AW0W61trvtBK6F4T, sdh6AsD2X1W)
    if GetWorld() == nil then
        return
    end
    SendPacketRaw(false, {
        type = pov1iJHBnLpK06JI9,
        state = Y9CNomEagk_68Dll,
        value = zuEOj3AH95x45,
        px = AW0W61trvtBK6F4T,
        py = sdh6AsD2X1W,
        x = AW0W61trvtBK6F4T * 32,
        y = sdh6AsD2X1W * 32,
    })
    local player = GetLocal()
    if pov1iJHBnLpK06JI9 == nil and player then
        SendVariantList({ [0] = "OnSetPos", [1] = { x = AW0W61trvtBK6F4T * 32, y = sdh6AsD2X1W * 32 } }, player.netid)
    end
end

function PrivatePath(BRqtfEAg4Bn, Z2qi2raNoPrtrx, o49eaP2HOdLMF7pnCk)
    if GetWorld() == nil then
        return
    end
    o49eaP2HOdLMF7pnCk = 100
    iX, iY = MyTile()
    if not iX then
        return
    end
    DistX = BRqtfEAg4Bn - iX
    DistY = Z2qi2raNoPrtrx - iY
    if DistY > 1 then
        for zRPUWhpGOXi7SM2jMp = 1, math.floor(DistY / 1) do
            iY = iY + 1
            GoPath(3, 1, 0, iX, iY)
            GoPath(nil, nil, nil, iX, iY)
            Sleep(o49eaP2HOdLMF7pnCk)
        end
    elseif DistY < -1 then
        for Gfwy2xTUPqK4b = 1, math.floor(DistY / -1) do
            iY = iY - 1
            GoPath(3, 1, 0, iX, iY)
            GoPath(nil, nil, nil, iX, iY)
            Sleep(o49eaP2HOdLMF7pnCk)
        end
    end
    if DistX > 1 then
        for bFGEl11y7b_h = 1, math.floor(DistX / 1) do
            iX = iX + 1
            GoPath(3, 1, 0, iX, iY)
            GoPath(nil, nil, nil, iX, iY)
            Sleep(o49eaP2HOdLMF7pnCk)
        end
    elseif DistX < -1 then
        for o8BhzJ2eN3SOr4MRk = 1, math.floor(DistX / -1) do
            iX = iX - 1
            GoPath(3, 1, 0, iX, iY)
            GoPath(nil, nil, nil, iX, iY)
            Sleep(o49eaP2HOdLMF7pnCk)
        end
    end
    iX, iY = BRqtfEAg4Bn, Z2qi2raNoPrtrx
    GoPath(3, 1, 0, iX, iY)
    GoPath(nil, nil, nil, iX, iY)
    Sleep(o49eaP2HOdLMF7pnCk)
end

function GetWorldSize()
    if (GetWorld()) == nil then
        return
    end
    if GetTile(209, 0) then
        return 209, 209
    else
        if GetTile(199, 0) then
            return 199, 199
        else
            if GetTile(149, 0) then
                return 149, 149
            else
                if GetTile(99, 0) then
                    return 99, 59
                else
                    if GetTile(29, 0) then
                        return 29, 29
                    else
                        return 199, 199
                    end
                end
            end
        end
    end
end
local LkZBq7GIOrWC9 = SafeItemId("Pay Wall") or 0
local H25AF735usVK = { [0] = true, [3898] = true, [15858] = true }
local rI7CywA5LyFw = { [3796] = true }

local function y53lN4rI2zkH6teLLU()
    H25AF735usVK = H25AF735usVK or {}
    rI7CywA5LyFw = rI7CywA5LyFw or {}
    if BypassPaywall then
        H25AF735usVK[LkZBq7GIOrWC9] = true
        rI7CywA5LyFw[LkZBq7GIOrWC9] = nil
        Log("`2Paywall block " .. LkZBq7GIOrWC9 .. " -> ALLOWED")
    else
        H25AF735usVK[LkZBq7GIOrWC9] = nil
        rI7CywA5LyFw[LkZBq7GIOrWC9] = true
        Log("`4Paywall block " .. LkZBq7GIOrWC9 .. " -> NOT ALLOWED")
    end
    if BypassWayBlock then
        H25AF735usVK[3796] = true
        rI7CywA5LyFw[3796] = nil
        Log("`2One way block 3796 -> ALLOWED")
    else
        H25AF735usVK[3796] = nil
        rI7CywA5LyFw[3796] = true
        Log("`4One way block 3796 -> NOT ALLOWED")
    end
end

local function GetTileBlockId(tile)
    if (GetWorld()) == nil then
        return
    end
    if not tile then
        return 0
    end
    if tile.fg and (tile.fg ~= 0) then
        return tile.fg
    end
    if tile.bg and (tile.bg ~= 0) then
        return tile.bg
    end
    return 0
end

function IsTileWalkable(tileX, tileY)
    if GetWorld() == nil then
        return
    end
    local maxX, maxY = GetWorldSize()
    if not maxX then
        return false
    end
    if tileX < 0 or tileY < 0 or tileX > maxX or tileY > maxY then
        return false
    end
    local tile = GetTile(tileX, tileY)
    if not tile then
        return false
    end
    local blockId = GetTileBlockId(tile)
    if (blockId ~= 0) and (H25AF735usVK[blockId] or PASSED_BLOCKS[blockId]) then
        return true
    end
    if (blockId ~= 0) and (rI7CywA5LyFw[blockId] or PASSED_BLOCKS[blockId]) then
        return false
    end
    if tile.fg == 0 and tile.bg == 0 then
        return true
    end
    if tile.flags and tile.flags.locked then
        return false
    end
    if CheckPath then
        local pathCheckOk, reachable = pcall(CheckPath, tileX, tileY)
        if pathCheckOk and reachable then
            return true
        end
    end
    return false
end

function FindSafePath(startX, startY, goalX, goalY, maxSteps)
    if (GetWorld()) == nil then
        return
    end
    maxSteps = (maxSteps or 2000)
    local openSet = {}
    local closedSet = {}
    local parents = {}
    local distance
    distance = function(x, y, destX, destY)
        return ((math.abs((x - destX))) + (math.abs((y - destY))))
    end
    local neighbors
    neighbors = function(x, y)
        return {
            [1] = { x = x, y = (y - 1) },
            [2] = { x = x, y = (y + 1) },
            [3] = { x = (x - 1), y = y },
            [4] = { x = (x + 1), y = y },
        }
    end
    local startKey = (startX .. ("," .. startY))
    openSet[startKey] = {
        x = startX,
        y = startY,
        g = 0,
        h = (distance(startX, startY, goalX, goalY)),
        f = (distance(startX, startY, goalX, goalY)),
    }
    local steps = 0
    while (next(openSet)) and (steps < maxSteps) do
        steps = (steps + 1)
        local currentKey, current = nil, nil
        for key, candidate in pairs(openSet) do
            if (not current) or (candidate.f < current.f) then
                current = candidate
                currentKey = key
            end
        end
        if not current then
            break
        end
        if (current.x == goalX) and (current.y == goalY) then
            local path = {}
            local node = current
            while node do
                table.insert(path, 1, { x = node.x, y = node.y })
                node = parents[(node.x .. ("," .. node.y))]
            end
            return path
        end
        openSet[currentKey] = nil
        closedSet[currentKey] = true
        local adjacent = neighbors(current.x, current.y)
        for index, neighbor in ipairs(adjacent) do
            local neighborKey = (neighbor.x .. ("," .. neighbor.y))
            if (not closedSet[neighborKey]) and (IsTileWalkable(neighbor.x, neighbor.y)) then
                local newCost = (current.g + 1)
                if (not openSet[neighborKey]) or (newCost < openSet[neighborKey].g) then
                    parents[neighborKey] = current
                    openSet[neighborKey] = {
                        x = neighbor.x,
                        y = neighbor.y,
                        g = newCost,
                        h = (distance(neighbor.x, neighbor.y, goalX, goalY)),
                        f = (newCost + (distance(neighbor.x, neighbor.y, goalX, goalY))),
                    }
                end
            end
        end
    end
    return nil
end

local function FindNearestReachable(targetX, targetY, radius, startX, startY)
    if (GetWorld()) == nil then
        return
    end
    radius = (radius or 5)
    local maxX, maxY = GetWorldSize()
    if not maxX then
        return nil
    end
    local candidates = {}
    for dx = -radius, radius, 1 do
        for dy = -radius, radius, 1 do
            local distance = ((math.abs(dx)) + (math.abs(dy)))
            if distance <= radius then
                local x, y = (targetX + dx), (targetY + dy)
                if (((x >= 0) and (y >= 0)) and (x <= maxX)) and (y <= maxY) then
                    if IsTileWalkable(x, y) then
                        table.insert(candidates, { x = x, y = y, d = distance })
                    end
                end
            end
        end
    end
    table.sort(candidates, function(left, right)
        return (left.d < right.d)
    end)
    for rank, candidate in ipairs(candidates) do
        if rank > 8 then
            break
        end
        local path = FindSafePath(startX, startY, candidate.x, candidate.y, 800)
        if path and (#path > 0) then
            return path, candidate.x, candidate.y
        end
    end
    return nil
end

function SafeFindPath(targetX, targetY, options)
    if Ghost and not PublicPNB then
        return
    end
    if not PublicPNB then
        return PrivatePath(targetX, targetY, 100)
    end
    if GetWorld() == nil then
        return false
    end
    options = 100
    local jyzDJGKsS66X1, lh6Gc_39wie8J5xMpz = MyTile()
    if not jyzDJGKsS66X1 then
        return false
    end
    if jyzDJGKsS66X1 == targetX and lh6Gc_39wie8J5xMpz == targetY then
        return true
    end
    local Y6age0A6XQrOezp = FindSafePath(jyzDJGKsS66X1, lh6Gc_39wie8J5xMpz, targetX, targetY, 1000)
    if Y6age0A6XQrOezp and #Y6age0A6XQrOezp > 0 then
        for wTfzHO_8RFO2sDCK, GFiaimiu9bE8P8B9_ in ipairs(Y6age0A6XQrOezp) do
            if wTfzHO_8RFO2sDCK > 1 then
                if IsTileWalkable(GFiaimiu9bE8P8B9_.x, GFiaimiu9bE8P8B9_.y) then
                    GoPath(3, 1, 0, GFiaimiu9bE8P8B9_.x, GFiaimiu9bE8P8B9_.y)
                    GoPath(nil, nil, nil, GFiaimiu9bE8P8B9_.x, GFiaimiu9bE8P8B9_.y)
                    Sleep(options)
                    local pkI6obsnij99do8G, NDNM0NnR0qh_Wy_H = MyTile()
                    if pkI6obsnij99do8G ~= GFiaimiu9bE8P8B9_.x or NDNM0NnR0qh_Wy_H ~= GFiaimiu9bE8P8B9_.y then
                        return
                    end
                else
                    local nf7FH8x0gWZvG7dg = GetTile(GFiaimiu9bE8P8B9_.x, GFiaimiu9bE8P8B9_.y)
                    local ZmF8yuYQFRzoz = nf7FH8x0gWZvG7dg and GetTileBlockId(nf7FH8x0gWZvG7dg) or 0
                    GoPath(3, 1, 0, GFiaimiu9bE8P8B9_.x, GFiaimiu9bE8P8B9_.y)
                    GoPath(nil, nil, nil, GFiaimiu9bE8P8B9_.x, GFiaimiu9bE8P8B9_.y)
                    Sleep(options)
                    local CLW2QydtgFm0tPy, OO2oV_eku2 = MyTile()
                    if CLW2QydtgFm0tPy == GFiaimiu9bE8P8B9_.x and OO2oV_eku2 == GFiaimiu9bE8P8B9_.y then
                        if ZmF8yuYQFRzoz ~= 0 then
                            PASSED_BLOCKS[ZmF8yuYQFRzoz] = true
                        end
                    else
                        return
                    end
                end
            end
        end
        return true
    end
    Log("`9No Path Found!")
    local p6dNSAf_2R7QU, xpIi9k2rKDiI5u, tXob2kDnhRv_RIz =
        FindNearestReachable(targetX, targetY, 10, jyzDJGKsS66X1, lh6Gc_39wie8J5xMpz)
    if p6dNSAf_2R7QU and #p6dNSAf_2R7QU > 0 then
        for Jompl3QeyI6Z, DLDlquqrM1qR in ipairs(p6dNSAf_2R7QU) do
            if Jompl3QeyI6Z > 1 then
                if IsTileWalkable(DLDlquqrM1qR.x, DLDlquqrM1qR.y) then
                    GoPath(3, 1, 0, DLDlquqrM1qR.x, DLDlquqrM1qR.y)
                    GoPath(nil, nil, nil, DLDlquqrM1qR.x, DLDlquqrM1qR.y)
                    Sleep(options)
                    local VF_5TmqXd8x81, _YJ20Ub1im = MyTile()
                    if VF_5TmqXd8x81 ~= DLDlquqrM1qR.x or _YJ20Ub1im ~= DLDlquqrM1qR.y then
                        return
                    end
                else
                    GoPath(3, 1, 0, DLDlquqrM1qR.x, DLDlquqrM1qR.y)
                    GoPath(nil, nil, nil, DLDlquqrM1qR.x, DLDlquqrM1qR.y)
                    Sleep(options)
                    local MO9BE4yyz3i, SS5VBaz19Gg8gRo8TT = MyTile()
                    if MO9BE4yyz3i ~= DLDlquqrM1qR.x or SS5VBaz19Gg8gRo8TT ~= DLDlquqrM1qR.y then
                        return
                    end
                end
            end
        end
        local E6i2N0cCmSTCRd9iH, Q55Y5z4Dv1_ = MyTile()
        local dH1iT0OdCsb = E6i2N0cCmSTCRd9iH
                and (math.abs(E6i2N0cCmSTCRd9iH - targetX) + math.abs(Q55Y5z4Dv1_ - targetY))
            or 999
        if dH1iT0OdCsb <= 10 then
            GoPath(3, 1, 0, targetX, targetY)
            GoPath(nil, nil, nil, targetX, targetY)
            Sleep(options)
            local EUJj8Ioo5i5b5, vRb14y0D5d2YV = MyTile()
            if EUJj8Ioo5i5b5 == targetX and vRb14y0D5d2YV == targetY then
                return true
            else
                return
            end
        else
            return
        end
    end
    return
end

function AutoConvert()
    Sleep(500)
    MaxGems = MaxGems or 300000
    local LcbcOdZFQ2uba4M = GetGems()
    if SuckBgems then
        if not BGemsID then
            BGemsID = SafeItemId("Infinity Gems")
        end
        if BGemsID then
            local Q72bc2r55O, yKKSQkXT6zuHU2rty = pcall(obj, BGemsID)
            if Q72bc2r55O then
                BGems = yKKSQkXT6zuHU2rty
            end
        else
            LogEvery("bgemsid", 60, "`4BGems item not found, Suck BGems skipped.")
        end
        if BGemsID and BGems >= 1000 then
            LogEvery("suck", 30, "Sucking Black Gems (" .. tostring(BGems) .. " on the floor)...")
            SendPacket(2, "action|dialog_return\ndialog_name|popup\nbuttonClicked|bgem_suckall\n")
            Sleep(1000)
        end
    end
    if AutoDonate then
        if inv(7188) > 2 then
            LogEvery("donate", 30, "Donating 2 BGL at X: " .. tostring(DonateX) .. ", Y: " .. tostring(DonateY))
            Wrench(DonateX, DonateY)
            Sleep(400)
            SendPacket(
                2,
                "action|dialog_return\ndialog_name|donate_item\nx|"
                    .. DonateX
                    .. "|\ny|"
                    .. DonateY
                    .. "|\nitem|7188|\ndoncount|2\n"
            )
            Sleep(1000)
        end
    end
    if AutoBuyWL then
        if inv(242) < 100 and inv(1796) < 100 and inv(7188) < 100 and LcbcOdZFQ2uba4M >= MaxGems then
            LogEvery("convert", 30, "Gems reached the limit, buying World Lock pack...")
            SendPacket(2, "action|buy\nitem|buy_worldlockpack")
            Sleep(1000)
        elseif inv(242) >= 100 and inv(1796) < 100 and inv(7188) < 100 then
            LogEvery("convert", 30, "Converting 100 World Lock into Diamond Lock...")
            SendPacketRaw(false, { type = 10, value = 242 })
            Sleep(1000)
        elseif inv(1796) >= 100 and inv(7188) < 100 then
            LogEvery("convert", 30, "Converting 100 Diamond Lock into BGL at the telephone...")
            SendPacket(
                2,
                "action|dialog_return\ndialog_name|telephone\nnum|53785|\nx|"
                    .. TelX
                    .. "|\ny|"
                    .. TelY
                    .. "|\nbuttonClicked|bglconvert"
            )
            Sleep(1000)
        elseif inv(7188) >= 100 then
            LogEvery("convert", 30, "Combining 100 BGL (make_bgl)...")
            SendPacket(2, "action|dialog_return\ndialog_name|info_box\nbuttonClicked|make_bgl")
            Sleep(1000)
        end
    end
    if ConvertDLBGL then
        if LcbcOdZFQ2uba4M >= MaxGems and inv(1796) < 100 and inv(7188) < 100 then
            LogEvery("convert", 30, "Gems reached the limit, converting gems to Diamond Lock at the telephone...")
            SendPacket(
                2,
                "action|dialog_return\ndialog_name|telephone\nnum|53785|\nx|"
                    .. TelX
                    .. "|\ny|"
                    .. TelY
                    .. "|\nbuttonClicked|dlconvert"
            )
            Sleep(1000)
        elseif inv(1796) >= 100 and inv(7188) < 100 then
            LogEvery("convert", 30, "Converting 100 Diamond Lock into BGL at the telephone...")
            SendPacket(
                2,
                "action|dialog_return\ndialog_name|telephone\nnum|53785|\nx|"
                    .. TelX
                    .. "|\ny|"
                    .. TelY
                    .. "|\nbuttonClicked|bglconvert"
            )
            Sleep(1000)
        elseif inv(7188) >= 100 then
            LogEvery("convert", 30, "Combining 100 BGL (make_bgl)...")
            SendPacket(2, "action|dialog_return\ndialog_name|info_box\nbuttonClicked|make_bgl")
            Sleep(1000)
        end
    end
    if ConvertBGL then
        if LcbcOdZFQ2uba4M > MaxGems and inv(7188) < 100 then
            LogEvery("convert", 30, "Gems reached the limit, converting gems to BGL at the telephone...")
            SendPacket(
                2,
                "action|dialog_return\ndialog_name|telephone\nnum|53785|\nx|"
                    .. TelX
                    .. "|\ny|"
                    .. TelY
                    .. "|\nbuttonClicked|bglconvert2"
            )
            Sleep(1000)
        elseif inv(7188) >= 100 then
            LogEvery("convert", 30, "Combining 100 BGL (make_bgl)...")
            SendPacket(2, "action|dialog_return\ndialog_name|info_box\nbuttonClicked|make_bgl")
            Sleep(1000)
        end
    end
end
local xbnXc60P22sj = {}
local pmLeMu9EdDXYL585M = nil
local FSQdS4mjCBzs7 = false

function bypass(h2LzBi0Qqp9LBY)
    if FSQdS4mjCBzs7 then
        return
    end
    FSQdS4mjCBzs7 = true
    local YXkFaJZ35uKT3, J_IWJNDoqSa1y0 = pcall(function()
        local uid = pmLeMu9EdDXYL585M
        if not uid or not xbnXc60P22sj[uid] then
            LogToConsole("Bypass aborted: no UID")
            return
        end
        Log("Attempting Bypass Login...")
        local v = xbnXc60P22sj[uid]
        SendVariantList(v)
        Sleep(15000)
        SendPacket(3, "action|join_request\nname|" .. tostring(h2LzBi0Qqp9LBY or WorldName) .. "\ninvitedWorld|0")
        for i = 1, 16 do
            Sleep(500)
            if GetWorld() ~= nil then
                break
            end
        end
    end)
    if not YXkFaJZ35uKT3 then
        Log("bypass err: " .. tostring(J_IWJNDoqSa1y0))
    end
    FSQdS4mjCBzs7 = false
    TryingBypass = false
    isBypass = false
end

function login(userId)
    if not ScriptRunning then
        return
    end
    if xbnXc60P22sj[userId] then
        SendVariantList(xbnXc60P22sj[userId])
        Sleep(15000)
        Log("Back To `0" .. WorldName)
        SendPacket(3, "action|join_request\nname|" .. WorldName .. "|\ninvitedWorld|0")
        Sleep(8000)
        if not logged then
            pmLeMu9EdDXYL585M = userId
        end
        Sleep(800)
        if GetWorld() ~= nil then
            Log("Successfully Join World")
            isBypass = false
            TryingBypass = false
            return
        end
    else
        LogToConsole("Error: UID not found - " .. userId)
    end
end

function BypassHook(variants)
    local AM1ga2s1TFrociCsc0, NTJ2K1yz7Yk = pcall(function()
        if variants[0] == "OnSendToServer" then
            local uid = tostring(variants[3])
            xbnXc60P22sj[uid] = variants
            if type(variants[4]) == "string" then
                pmLeMu9EdDXYL585M = uid
            end
        elseif
            variants[0] == "OnConsoleMessage"
            and type(variants[1]) == "string"
            and variants[1]:find("`oLogging")
        then
            pmLeMu9EdDXYL585M = nil
        end
    end)
    if not AM1ga2s1TFrociCsc0 then
        Log("bypass hook err: " .. tostring(NTJ2K1yz7Yk))
    end
end
AddHook("onvariant", "bypass", BypassHook)

function BypassReady()
    if not BypassLogin then
        return true
    end
    if next(xbnXc60P22sj) == nil then
        Log(
            "`4Bypass Login is enabled but Account not found! Set it up first: GUI > General Settings > click 'Setting Now', log in again, then press Start."
        )
        TextOverlay("`4Account not found! Click Setting Now first, then Start.")
        return false
    end
    return true
end
local o3XgcQdbLDYvg2 = 0

function SettingNow()
    local currentTime = os and os.time() or 0
    if currentTime < o3XgcQdbLDYvg2 then
        TextOverlay("`9Setting Now is already running, please wait...")
        return
    end
    if ScriptRunning and not BypassLogin then
        TextOverlay("`4Enable Bypass Login or stop the script first.")
        return
    end
    o3XgcQdbLDYvg2 = currentTime + 15
    RunThread(function()
        local ok, err = pcall(function()
            Log("`9Setting Now: disconnecting...")
            TextOverlay("`9Disconnecting... please log in again to register your account.")
            SendPacket(3, "action|quit")
            Log("Setting Now: sent 'action|quit'")
            for i = 1, 8 do
                Sleep(500)
                if GetWorld() == nil then
                    break
                end
            end
            if GetWorld() == nil then
                Log("`2Setting Now: disconnected. Log in again and your account will appear in the list.")
                TextOverlay("`2Disconnected! Log in again to register your account.")
            else
                Log("`4Setting Now: still in the world. Please log out manually, then log in again.")
                TextOverlay("`4Auto disconnect failed. Please log out manually, then log in again.")
            end
        end)
        if not ok then
            Log("`4Setting Now error: " .. tostring(err))
        end
        o3XgcQdbLDYvg2 = 0
    end)
end

function ReinstallOnvariant()
    pcall(RemoveHook, "onvariant")
    AddHook("onvariant", "onvariant", onvariant)
end

function BuildConsumableList()
    local items = {}
    if ConsumeArroz then
        table.insert(items, 4604)
    end
    if ConsumeClover then
        table.insert(items, 528)
    end
    if ConsumeSongpyeon then
        table.insert(items, 1056)
    end
    return items
end

function NeedConsumable()
    if (os and os.time() or 0) < (ConsumableRetryAt or 0) then
        return false
    end
    local h_uBOc1V5NIF8aYL = BuildConsumableList()
    if #h_uBOc1V5NIF8aYL == 0 then
        return false
    end
    for St3iVpPmxM6ypH, JOQzVGwo_7b7ac in ipairs(h_uBOc1V5NIF8aYL) do
        if inv(JOQzVGwo_7b7ac) < 1 then
            return true
        end
    end
    return false
end
wasOffline = false
offlineSince = 0
reconnectTries = 0
lastBypassWarn = 0
DelayEntering = 8000

function ResetStateAfterJoin()
    Taking = false
    CheatOn = false
    CheatOff = false
    PendingCheatOn = false
    CheatStopped = true
    MagW = false
    Ghost = false
    arroz = false
    clover = false
    cheat = false
    local aqHs0Ar4_m, viJaZPubcaMhX2001 = pcall(inv, 5640)
    GetRemote = (aqHs0Ar4_m and (viJaZPubcaMhX2001 or 0) > 0) and true or false
    if GetRemote then
        PendingCheatOn = true
    end
    Log("Rejoin complete. Remote " .. (GetRemote and "found, resuming PNB." or "not found, taking a new one."))
    pcall(wrenchMe)
    Sleep(1500)
end

function EnsureInWorld()
    local currentWorld = GetWorld()
    local v6uTf9JyP4 = false
    if currentWorld ~= nil and WorldName and not Taking then
        local worldUpper = tostring(currentWorld.name or ""):upper()
        v6uTf9JyP4 = (worldUpper ~= "" and worldUpper ~= tostring(WorldName):upper())
    end
    if currentWorld ~= nil and not v6uTf9JyP4 then
        if wasOffline then
            Sleep(2500)
            if GetWorld() == nil then
                return false
            end
            wasOffline = false
            reconnectTries = 0
            ResetStateAfterJoin()
            Log("`2Successfully Join World")
            if WebhookPNB then
                ReconnectedWebhook()
            end
        end
        return true
    end
    if not wasOffline then
        wasOffline = true
        offlineSince = os and os.time() or 0
        reconnectTries = 0
        if currentWorld == nil then
            Log("`4Disconnected! Reconnecting...")
            if WebhookPNB then
                if BypassLogin then
                    BypassLoginWebhook()
                else
                    ReconnectingWebhook()
                end
            end
        end
    end
    reconnectTries = reconnectTries + 1
    if currentWorld == nil then
        if BypassLogin then
            if pmLeMu9EdDXYL585M and xbnXc60P22sj[pmLeMu9EdDXYL585M] then
                Log(("Reconnect attempt #%d (Bypass Login)"):format(reconnectTries))
                bypass()
            else
                local O0YGtHkAvaK = os and os.time() or 0
                if O0YGtHkAvaK - lastBypassWarn >= 30 then
                    lastBypassWarn = O0YGtHkAvaK
                    Log(
                        "`4Bypass Login is enabled but no account is selected. Open GUI > General Settings > click 'Login as ...' (if N/A, click 'Setting Now')."
                    )
                end
                Sleep(2000)
            end
            return false
        end
        Sleep(2000)
    end
    Log(("Back To `0%s (attempt #%d)"):format(tostring(WorldName), reconnectTries))
    SendPacket(3, "action|join_request\nname|" .. tostring(WorldName) .. "\ninvitedWorld|0")
    for VcH85J46Ye = 1, DelayEntering // 500 do
        Sleep(500)
        if GetWorld() ~= nil then
            break
        end
    end
    return false
end

function AutoPNB()
    if not ScriptRunning then
        return
    end
    if not Mag or #Mag == 0 then
        return false
    end
    if not Now or Now < 1 then
        Now = 1
    end
    if Now > #Mag then
        Now = 1
    end
    if Ghost and not PublicPNB then
        Ghost = false
        Sleep(500)
        Log("Toggling ghost mode (/ghost)")
        SendPacket(2, "action|input\n|text|/ghost")
        if IgnoreOther then
            Log("Re-entering the world to apply Ignore Other...")
            SendPacket(3, "action|join_request\nname|" .. WorldName .. "|\ninvitedWorld|0")
            Sleep(2000)
        end
    end
    if Ghost and not PublicPNB then
        return
    end
    if BlockSB and GetWorld() ~= nil then
        BlockSB = false
        Sleep(500)
        Log("Disabling radio (/radio)")
        SendPacket(2, "action|input\n|text|/radio")
    end
    if AllMagEmpty then
        Log("`4All Magplants are empty! Searching again...")
        Safe("AllEmptyWebhook", AllEmptyWebhook)
        AllMagEmpty = false
    end
    if TakeConsumable and GetWorld() ~= nil and GetRemote and NeedConsumable() then
        Sleep(500)
        TakeConsumes()
    end
    if arroz and ConsumeArroz and GetRemote and not AutoBuff then
        LogEvery("eat", 30, "Arroz buff expired, eating Arroz...")
        SafeFindPath(pnbX, pnbY, 550)
        Sleep(2000)
        AutoConsume(4604)
        return true
    elseif clover and ConsumeSongpyeon and GetRemote and not AutoBuff then
        LogEvery("eat", 30, "Lucky buff expired, eating Songpyeon...")
        SafeFindPath(pnbX, pnbY, 550)
        Sleep(2000)
        AutoConsume(1056)
        return true
    elseif clover and ConsumeClover and GetRemote and not AutoBuff then
        LogEvery("eat", 30, "Lucky buff expired, eating Clover...")
        SafeFindPath(pnbX, pnbY, 550)
        Sleep(2000)
        AutoConsume(528)
        return true
    elseif cheat and AutoBuyCheats then
        LogEvery("buycheat", 30, "Cheat expired, buying cheats...")
        SendPacket(2, "action|dialog_return\ndialog_name|buycheat\ndialog_name|cheats\nbuttonClicked|1\n")
        Sleep(5000)
        MagW = false
        GetRemote = false
        CheatOff = true
        Sleep(2000)
        return true
    end
    if CheatOff and not GetRemote then
        Sleep(500)
        CheatOff = false
        CheatTurnOff()
        if PublicPNB then
            Sleep(800)
            Log("Respawning (Public PNB)...")
            SendPacket(2, "action|respawn\n")
            Sleep(3000)
        end
        Log(("Stop PnB! Last Magplant On #%d"):format(Now))
        CheatStopped = true
    end
    if GetRemote then
        if pnbX and pnbY then
            if not Taking then
                local iEznTRLZ5N = GetLocal()
                if iEznTRLZ5N and iEznTRLZ5N.pos then
                    local K9kQm5o8Yev = math.floor(iEznTRLZ5N.pos.x / 32)
                    local fYg5ejiPKY0w99 = math.floor(iEznTRLZ5N.pos.y / 32)
                    if K9kQm5o8Yev ~= pnbX or fYg5ejiPKY0w99 ~= pnbY then
                        LogEvery(
                            "walk",
                            10,
                            "Moving to PnB position X: " .. math.floor(pnbX) .. ", Y: " .. math.floor(pnbY)
                        )
                        CheatTurnOff()
                        Sleep(650)
                        wrenchMe()
                        SafeFindPath(pnbX, pnbY, 550)
                        PendingCheatOn = true
                        CheatOn = false
                    else
                        if PendingCheatOn then
                            local of72BHZxfYam = GetLocal()
                            if of72BHZxfYam and pnbX and pnbY then
                                local xKwf6j9x65F7BLXx = of72BHZxfYam.pos.x // 32
                                local o0LielH0tzg7U8BxNW = of72BHZxfYam.pos.y // 32
                                if xKwf6j9x65F7BLXx == pnbX and o0LielH0tzg7U8BxNW == pnbY then
                                    PendingCheatOn = false
                                    CheatOn = true
                                    Log("Arrived at PnB: enabling CheatOn.")
                                    if VerticalPNB then
                                        Log("Vertical PNB: teleporting to vertical spot")
                                        SafeChange("[C] Ghost mode", true)
                                        FindTPVertical(pnbX, pnbY)
                                    elseif MirrorPNB then
                                        Log("Mirror PNB: teleporting to the left spot")
                                        SafeChange("[C] Ghost mode", true)
                                        FindTPLeft(pnbX, pnbY)
                                    end
                                    Sleep(2000)
                                else
                                    return
                                end
                            else
                                return
                            end
                        end
                        if CheatOn then
                            CheatOn = false
                            CheatTurnOn()
                            Log(string.format("Start PnB! On Position X : `2%d, `1Y : `2%d", pnbX, pnbY))
                        end
                        AutoConvert()
                    end
                end
                CheckTime()
            end
            return true
        elseif GetWorld() == nil then
            return
        end
    else
        local gAd4abJKXqS4mU = Mag[Now]
        if gAd4abJKXqS4mU and gAd4abJKXqS4mU.x and gAd4abJKXqS4mU.y then
            if CheatStopped then
                Sleep(500)
                LogOnce(
                    "takeremote",
                    ("Taking remote from Magplant #%d/%d at X: %d, Y: %d"):format(
                        Now,
                        #Mag,
                        gAd4abJKXqS4mU.x,
                        gAd4abJKXqS4mU.y
                    )
                )
                if PublicPNB then
                    if IsTileWalkable(gAd4abJKXqS4mU.x, gAd4abJKXqS4mU.y - 1) then
                        SafeFindPath(gAd4abJKXqS4mU.x, gAd4abJKXqS4mU.y - 1, 550)
                        Wrench(gAd4abJKXqS4mU.x, gAd4abJKXqS4mU.y)
                    else
                        if GetWorld() ~= nil then
                            Log("AutoPNB: Current mag blocked, advancing to next.")
                            Now = (Now == #Mag) and 1 or (Now + 1)
                        else
                            return false
                        end
                    end
                else
                    SafeFindPath(gAd4abJKXqS4mU.x, gAd4abJKXqS4mU.y - 1, 550)
                    Wrench(gAd4abJKXqS4mU.x, gAd4abJKXqS4mU.y)
                end
                return true
            else
                Sleep(500)
            end
        elseif not gAd4abJKXqS4mU then
            Now = (Now == #Mag) and 1 or (Now + 1)
            Log("AutoPNB: Current mag missing, advancing to next.")
            local b_mhL8u6pBKMyT = Mag[Now]
            if b_mhL8u6pBKMyT and b_mhL8u6pBKMyT.x and b_mhL8u6pBKMyT.y then
                SafeFindPath(b_mhL8u6pBKMyT.x, b_mhL8u6pBKMyT.y - 1, 550)
                return true
            end
        elseif GetWorld() == nil then
            return
        end
    end
    return false
end

local function handleVariant(variants)
    local eventName = variants[0]
    local arg1 = variants[1]
    local arg2 = variants[2]
    local arg3 = variants[3]
    local arg4 = variants[4]
    if eventName == "OnSendToServer" then
        local HHv_cH3ZTzQcN = tostring(arg3)
        xbnXc60P22sj[HHv_cH3ZTzQcN] = variants
        if arg4 and type(arg4) == "string" then
            pmLeMu9EdDXYL585M = HHv_cH3ZTzQcN
        end
    elseif eventName == "OnConsoleMessage" and type(arg1) == "string" and arg1:find("`oLogging") then
        pmLeMu9EdDXYL585M = nil
    end
    if GetWorld() == nil then
        return false
    elseif eventName == "OnSDBroadcast" then
        Log("Super Broadcast detected, toggling /radio")
        SendPacket(2, "action|input\n|text|/radio")
    elseif type(arg1) == "string" and arg1:find("backpack slots.") then
        if arg1:find("Ghost in the shell") then
            Ghost = false
        else
            Ghost = true
        end
        if arg1:find("Breaking Gems") then
            arroz = false
        else
            arroz = true
        end
        if arg1:find("Lucky!") then
            clover = false
        else
            clover = true
        end
        if arg1:find("Cheater") then
            cheat = false
        else
            cheat = true
        end
        LogEvery(
            "status",
            20,
            ("Buff status: Ghost=%s, Arroz=%s, Lucky=%s, Cheater=%s"):format(
                Ghost and "OFF" or "ON",
                arroz and "OFF" or "ON",
                clover and "OFF" or "ON",
                cheat and "OFF" or "ON"
            )
        )
        return false
    elseif eventName == "OnConsoleMessage" then
        if type(arg1) == "string" and arg1:find("Radio enabled,") then
            BlockSB = true
        end
        if type(arg1) == "string" and arg1:find("World Locked") then
            if arg1:find(WorldName, 1, true) then
                Log("World locked message received for this world.")
                MagW = false
                GetRemote = false
            else
                Log("World locked message received for another world, going back to " .. tostring(WorldName))
                MagW = false
                GetRemote = false
                Ghost = true
                SendPacket(3, "action|join_request\nname|" .. WorldName .. "|\ninvitedWorld|0")
            end
        end
        if type(arg1) == "string" and arg1:find("Your luck has worn off.") then
            Log("Lucky buff worn off.")
            clover = true
        end
        if type(arg1) == "string" and arg1:find("Your stomach's rumbling.") then
            Log("Arroz buff worn off.")
            arroz = true
        end
        if type(arg1) == "string" and arg1:find("boringness.") then
            Log("Cheat expired (boringness).")
            cheat = true
        end
        if type(arg1) == "string" and arg1:find("You're luckier than before!") then
            Log("Lucky buff active.")
            clover = false
        end
        if type(arg1) == "string" and arg1:find("chance of a gem") then
            Log("Arroz buff active.")
            arroz = false
        end
        if type(arg1) == "string" and arg1:find("cheater!") then
            Log("Cheat active.")
            cheat = false
        end
    end
    if not MagW then
        if not Ghost then
            MagW = true
        end
    end
    if eventName == "OnTalkBubble" then
        if arg2 and arg2:find("You received a MAGPLANT 5000 Remote") then
            Log(("Remote received from Magplant #%d"):format(Now))
            ResetLogOnce("takeremote")
            GetRemote = true
            PendingCheatOn = true
            Taking = false
        elseif arg2 and arg2:find("The MAGPLANT 5000 is empty") and not CheatOff and not AutoRemote then
            Log(("Magplant #%d is empty, switching to the next one."):format(Now))
            GetRemote = false
            CheatOff = true
            MagW = false
            CheatStopped = false
            Taking = true
        end
    elseif eventName == "OnDialogRequest" and not GetRemote then
        if not Mag or #Mag == 0 then
            return false
        end
        local Rh61RD3oVCebeHr_T = Mag[Now]
        if not Rh61RD3oVCebeHr_T then
            return false
        end
        if
            arg1
            and arg1:find("ACTIVE")
            and arg1:find(Rh61RD3oVCebeHr_T.x .. "\n")
            and arg1:find(Rh61RD3oVCebeHr_T.y .. "\n")
        then
            if arg1:find("Seed") then
                Log(("Magplant #%d contains seeds, skipping."):format(Now))
                Now = (Now == #Mag) and 1 or (Now + 1)
            else
                SendPacket(
                    2,
                    "action|dialog_return\ndialog_name|magplant_edit\nx|"
                        .. Rh61RD3oVCebeHr_T.x
                        .. "|\ny|"
                        .. Rh61RD3oVCebeHr_T.y
                        .. "|\nbuttonClicked|getRemote\n"
                )
            end
        elseif
            arg1
            and arg1:find("DISABLED")
            and arg1:find(Rh61RD3oVCebeHr_T.x .. "\n")
            and arg1:find(Rh61RD3oVCebeHr_T.y .. "\n")
        then
            Log(("Magplant #%d is disabled, skipping."):format(Now))
            if WebhookPNB and Now == #Mag then
                AllMagEmpty = true
            end
            Now = (Now == #Mag) and 1 or (Now + 1)
        elseif
            arg1
            and arg1:find("The machine is disabled.")
            and arg1:find(Rh61RD3oVCebeHr_T.x .. "\n")
            and arg1:find(Rh61RD3oVCebeHr_T.y .. "\n")
        then
            Log(("Magplant #%d is disabled, skipping."):format(Now))
            if WebhookPNB and Now == #Mag then
                AllMagEmpty = true
            end
            Now = (Now == #Mag) and 1 or (Now + 1)
        end
    end
    return false
end

function onvariant(variants)
    local handled, variantError = pcall(handleVariant, variants)
    if not handled then
        Log("`4onvariant error: " .. tostring(variantError))
        return false
    end
    return variantError
end

function FNum(number)
    number = ((tonumber(number)) or 0)
    if number >= 1000000000.0 then
        return string.format("%.2fB", (number / 1000000000.0))
    else
        if number >= 1000000.0 then
            return string.format("%.1fM", (number / 1000000.0))
        else
            if number >= 1000.0 then
                return string.format("%.0fK", (number / 1000.0))
            else
                return tostring(number)
            end
        end
    end
end

function FTime(duration)
    duration = ((tonumber(duration)) or 0)
    days = math.floor((duration / 86400))
    hours = math.floor(((duration % 86400) / 3600))
    minutes = math.floor(((duration % 3600) / 60))
    seconds = math.floor((duration % 60))
    if days > 0 then
        return string.format("%sd %sh %sm %ss", days, hours, minutes, seconds)
    else
        if hours > 0 then
            return string.format("%sh %sm %ss", hours, minutes, seconds)
        else
            if minutes > 0 then
                return string.format("%sm %ss", minutes, seconds)
            else
                if seconds >= 0 then
                    return string.format("%ss", seconds)
                end
            end
        end
    end
end

function AllEmptyWebhook()
    math.randomseed(os.time())
    local payload = (
        '{\n  "embeds": [\n    {\n      "title": "<a:warning:1370780755172528168> CZG PNB LOG",\n      "color": 15844367,\n      "fields": [\n        {\n          "name": "Status: All Magplants Are Empty!",\n          "value": "**'
        .. (
            Nick
            .. (
                '** Now Is Still Searching Magplant...",\n          "inline": false\n        }\n      ],\n      "thumbnail": {"url": "https://i.ibb.co/DgGWYf1b/IMG-20261223-WA0002.jpg"},\n      "footer": {\n        "text": "Today At '
                .. ((os.date("%H:%M")) .. '"\n      }\n    }\n  ]\n}\n')
            )
        )
    )
    SendWebhook(WebhookUrl, payload)
end

function ReconnectedWebhook()
    math.randomseed(os.time())
    local payload = (
        '{\n  "embeds": [\n    {\n      "title": "<a:verifieds:1407221429568536616> CZG PNB LOG",\n      "color": 15844367,\n      "fields": [\n        {\n          "name": "Status: Success Reconnect!",\n          "value": "**'
        .. (
            Nick
            .. (
                "** Now Is In **"
                .. (
                    WorldName
                    .. (
                        '**",\n          "inline": false\n        }\n      ],\n      "thumbnail": {"url": "https://i.ibb.co/DgGWYf1b/IMG-20261223-WA0002.jpg"},\n      "footer": {\n        "text": "Today At '
                        .. ((os.date("%H:%M")) .. '"\n      }\n    }\n  ]\n}\n')
                    )
                )
            )
        )
    )
    if WebhookReconnect then
        SendWebhook(WebhookUrl, payload)
    else
        return
    end
end

function ReconnectingWebhook()
    math.randomseed(os.time())
    local payload = (
        '{\n  "embeds": [\n    {\n      "title": "<a:warning:1370780755172528168> CZG PNB LOG",\n      "color": 15844367,\n      "fields": [\n        {\n          "name": "Status: Reconnecting...",\n          "value": "**'
        .. (
            Nick
            .. (
                '** Is Disconnected!",\n          "inline": false\n        }\n      ],\n      "thumbnail": {"url": "https://i.ibb.co/DgGWYf1b/IMG-20261223-WA0002.jpg"},\n      "footer": {\n        "text": "Today At '
                .. ((os.date("%H:%M")) .. '"\n      }\n    }\n  ]\n}\n')
            )
        )
    )
    if WebhookReconnect then
        SendWebhook(WebhookUrl, payload)
    else
        return
    end
end

function BypassLoginWebhook()
    math.randomseed(os.time())
    local payload = (
        '{\n  "embeds": [\n    {\n      "title": "<a:orangewarning:1467395776597594164> CZG PNB LOG",\n      "color": 15844367,\n      "fields": [\n        {\n          "name": "Status: Bypassing Reconnect...",\n          "value": "**'
        .. (
            Nick
            .. (
                '** Is Disconnected!",\n          "inline": false\n        }\n      ],\n      "thumbnail": {"url": "https://i.ibb.co/DgGWYf1b/IMG-20261223-WA0002.jpg"},\n      "footer": {\n        "text": "Today At '
                .. ((os.date("%H:%M")) .. '"\n      }\n    }\n  ]\n}\n')
            )
        )
    )
    SendWebhook(WebhookUrl, payload)
end

function SendInfoPNB()
    math.randomseed(os.time())
    PGems = pcall(obj) and obj(PGemsID) or PGems
    BGems = pcall(obj) and obj(BGemsID) or BGems
    Gems = GetGems()
    Songpyeon = pcall(inv) and inv(1056) or Songpyeon
    Clover = pcall(inv) and inv(528) or Clover
    Arroz = pcall(inv) and inv(4604) or Arroz
    BLK = pcall(inv) and inv(11550) or BLK
    BGL = pcall(inv) and inv(7188) or BGL
    DL = pcall(inv) and inv(1796) or DL
    if NoGemsDrop then
        if ConvertDL then
            TotalLocks = tonumber(BLK .. BGL .. DL)
            LockBefore = TotalLocks
        end
    else
        BGemsBefore = BGems
    end
    Payload = '{"embeds":[\n  {\n    "title": "<:penjudi:1585263501264552046> CZG PNB <:penjudi:1585263501264552046>",\n    "color": 15844367,\n    "description": "> \240\159\159\162 **PNB Running** \194\183 update <t:'
        .. os.time()
        .. ':R>\\n\226\150\172\226\150\172\226\150\172\226\150\172\226\150\172\226\150\172\226\150\172\226\150\172\226\150\172\226\150\172\226\150\172\226\150\172\226\150\172\226\150\172",\n    "fields": [\n      {"name": "<:penjudi:1585263501264552046> Account", "value": "> '
        .. Nick
        .. '", "inline": false},\n      {"name": "<:jamer:1585263362214727701> World", "value": "> '
        .. WorldName
        .. '", "inline": false},\n      {"name": "<:magplant:1585263425897111705> Magplant", "value": "> `'
        .. Now
        .. " / "
        .. #Mag
        .. '`", "inline": false},\n      {"name": "<:antidote:1585263250281599067> Consumables", "value": "> '
        .. Songpyeon
        .. " <:songpeypon:1585263227267457034> "
        .. Clover
        .. " <:clover:1585263167473189015> "
        .. Arroz
        .. ' <:arroz:1412036332640800859>", "inline": false},\n      {"name": "<:Worldlock:977344300004294666> Total Locks", "value": "> '
        .. BLK
        .. " <:ireng:1344481043864092672> "
        .. BGL
        .. " <:bgl:1344293284201369620> "
        .. DL
        .. ' <:dl:1370773297930702989>", "inline": false},\n      {"name": "<:gems:1585263472374063166> Current Gems", "value": "> `'
        .. FNum(Gems)
        .. '`", "inline": false},\n      {"name": "<:gems:1585263472374063166> Gems Drop", "value": "> '
        .. FNum(BGems)
        .. " <:bgems:1412036304715120791> "
        .. FNum(PGems)
        .. ' <:pgems:1412036250927628369>\\n\226\150\172\226\150\172\226\150\172\226\150\172\226\150\172\226\150\172\226\150\172\226\150\172\226\150\172\226\150\172\226\150\172\226\150\172\226\150\172\226\150\172", "inline": false},\n      {"name": "<:time:1375787792285564988> Uptime", "value": "> `'
        .. FTime(os.time() - StartTime)
        .. '`", "inline": false}\n    ],\n    "footer": {"text": "CZG PNB | Base by Dederika (Today At '
        .. os.date("%H:%M")
        .. ')"},\n    "thumbnail": {"url": "https://i.ibb.co/DgGWYf1b/IMG-20261223-WA0002.jpg"}\n  }\n]\n}'
    SendWebhook(WebhookUrl, Payload)
end

function AutoConsume(itemId)
    SendPacketRaw(false, { type = 3, value = itemId, px = pnbX, py = pnbY, x = pnbX * 32, y = pnbY * 32 })
    Sleep(500)
end
local qlnWTt23So6C = inv
local CC67hnShR5H = GetObjectList
local SYOUD2Yif9frkFZ = SendPacketRaw
local sUb6yqn2JRav = Sleep
initialDone = false
waitingForRemote = false

function TakeConsumes()
    ConsumableID = BuildConsumableList()
    if TakeConsumable then
        if GetWorld() ~= nil then
            if not ConsumableID or #ConsumableID == 0 then
                Log("No ConsumableID configured.")
                return
            end
            for _0qWCtiugOqwUz, XL06XR0j8Xc0 in ipairs(ConsumableID) do
                if qlnWTt23So6C(XL06XR0j8Xc0) < 1 then
                    Taking = true
                    GetRemote = false
                    CheatOn = false
                    CheatOff = false
                    MagW = false
                    pcall(RemoveHook, "onvariant")
                    Log("Consumable ID " .. XL06XR0j8Xc0 .. " is out, going to get more...")
                    local hNZS5bXH3mTuUK = 0
                    repeat
                        hNZS5bXH3mTuUK = hNZS5bXH3mTuUK + 1
                        if GetWorld() == nil and BypassLogin then
                            if pmLeMu9EdDXYL585M and xbnXc60P22sj[pmLeMu9EdDXYL585M] then
                                bypass(WorldConsume)
                            else
                                sUb6yqn2JRav(2000)
                            end
                        elseif GetWorld() == nil or GetWorld().name ~= WorldConsume then
                            Log("Going to consume world: " .. tostring(WorldConsume))
                            SendPacket(3, "action|join_request\nname|" .. WorldConsume .. "|\ninvitedWorld|0")
                            sUb6yqn2JRav(7000)
                        else
                            sUb6yqn2JRav(800)
                        end
                        if AutoBuyConsumables then
                            local ed4SvKZObE9RO = ConsumableID
                            Log("Trying to buy consumable ID: " .. XL06XR0j8Xc0 .. " from vending...")
                            local D28iOgFpH0j_ = false
                            for Vz8YCrp9Va68, rBIi74aMp29U in pairs(GetTiles()) do
                                if rBIi74aMp29U.fg == 9268 then
                                    if rBIi74aMp29U.extra then
                                        local uuFFuXfT_oFVIEGk7m = rBIi74aMp29U.extra.lastupdate
                                        local km1B5SjrpUpeB = rBIi74aMp29U.extra.owner or 0
                                        if
                                            uuFFuXfT_oFVIEGk7m == XL06XR0j8Xc0
                                            and km1B5SjrpUpeB >= 1
                                            and km1B5SjrpUpeB <= MaxPrice
                                        then
                                            Log("=================================")
                                            Log(
                                                string.format("Found Vending At %d,%d:", rBIi74aMp29U.x, rBIi74aMp29U.y)
                                            )
                                            Log(">>> ItemID: " .. tostring(uuFFuXfT_oFVIEGk7m))
                                            Log(">>> Price: " .. tostring(km1B5SjrpUpeB))
                                            Log("=================================")
                                            if PrivateBFG then
                                                PublicPNB = true
                                            end
                                            SafeFindPath(rBIi74aMp29U.x, rBIi74aMp29U.y, 550)
                                            sUb6yqn2JRav(500)
                                            Wrench(rBIi74aMp29U.x, rBIi74aMp29U.y)
                                            sUb6yqn2JRav(200)
                                            SendPacket(
                                                2,
                                                "action|dialog_return\ndialog_name|vend_buyconfirm|\nx|"
                                                    .. rBIi74aMp29U.x
                                                    .. "|\ny|"
                                                    .. rBIi74aMp29U.y
                                                    .. "|\nbuyamount|"
                                                    .. BuyAmount
                                                    .. "|\n"
                                            )
                                            sUb6yqn2JRav(800)
                                            D28iOgFpH0j_ = true
                                            break
                                        end
                                    end
                                end
                            end
                            if D28iOgFpH0j_ then
                                Log("Successfully bought consumable ID: " .. XL06XR0j8Xc0)
                                D28iOgFpH0j_ = false
                                if PrivateBFG then
                                    PublicPNB = false
                                end
                            else
                                Log("No vending found for item ID: " .. XL06XR0j8Xc0 .. " with price 1-" .. MaxPrice)
                            end
                        else
                            Log("Taking Consumable...")
                            local xTA7j_O4gmNV3 = CC67hnShR5H() or {}
                            for HkypYw94b2HqLOojJ, mNYgdKlP2eUs94b9 in pairs(xTA7j_O4gmNV3) do
                                if mNYgdKlP2eUs94b9.id == XL06XR0j8Xc0 then
                                    sUb6yqn2JRav(500)
                                    SendPacket(
                                        2,
                                        "action|dialog_return\ndialog_name|cheats\ncheck_autofarm|0\ncheck_bfg|0\ncheck_gems|1\ncheck_lonely|0\ncheck_ignoreo|0\ncheck_ignoref|0\n"
                                    )
                                    sUb6yqn2JRav(5000)
                                    SendPacket(2, "action|respawn\n")
                                    sUb6yqn2JRav(5000)
                                    SafeFindPath(
                                        math.floor(mNYgdKlP2eUs94b9.pos.x / 32),
                                        math.floor(mNYgdKlP2eUs94b9.pos.y / 32),
                                        500
                                    )
                                    sUb6yqn2JRav(DelayTake)
                                    if ghost then
                                        SendPacket(2, "action|input\n|text|/ghost")
                                        ghost = false
                                    end
                                    sUb6yqn2JRav(DelayTake)
                                    if qlnWTt23So6C(XL06XR0j8Xc0) > 0 then
                                        Log("Successfully Take Item! ID=" .. XL06XR0j8Xc0)
                                        took = true
                                    end
                                    if not ghost then
                                        SendPacket(2, "action|input\n|text|/ghost")
                                        ghost = true
                                    end
                                    sUb6yqn2JRav(DelayTake)
                                    break
                                end
                            end
                        end
                    until qlnWTt23So6C(XL06XR0j8Xc0) >= 1 or hNZS5bXH3mTuUK >= 10 or not ScriptRunning
                    if qlnWTt23So6C(XL06XR0j8Xc0) >= 1 then
                        Log("Consumables is ready! BFG Mode Actived!")
                    else
                        Log(
                            "`4Failed to get consumable ID "
                                .. XL06XR0j8Xc0
                                .. " after "
                                .. hNZS5bXH3mTuUK
                                .. " attempts. Will retry in 5 minutes."
                        )
                        ConsumableRetryAt = (os and os.time() or 0) + 300
                    end
                    Log("Returning to PNB world: " .. tostring(WorldName))
                    SendPacket(3, "action|join_request\nname|" .. WorldName .. "|\ninvitedWorld|0")
                    sUb6yqn2JRav(7000)
                    Taking = false
                    sUb6yqn2JRav(1200)
                    ReinstallOnvariant()
                    sUb6yqn2JRav(800)
                    wrenchMe()
                end
            end
        elseif GetWorld() == nil then
            sUb6yqn2JRav(2000)
        end
    end
end

function StartPNB(token)
    token = token or RunToken
    if GetWorld() == nil then
        Log("`4Please enter a world before starting PNB!")
        TextOverlay("`4Please enter a world before starting PNB!")
        return
    end
    if os or not WebhookPNB then
        WorldName = GetWorld().name or "Unknown"
        if not Mag or #Mag == 0 then
            Log("`7Please Set Magplant Background")
            TextOverlay("`4No Magplant found! Check BackgroundID.")
        else
            Log("`8Please Wait A Moment...")
            sUb6yqn2JRav(200)
            SafeChange("[C] Modfly", true)
            LastTime = os and os.time() or 0
            MaxGems = MaxGems or 0
            local NPems23XbYCf4 = GetLocal()
            Nick = (
                NPems23XbYCf4
                and NPems23XbYCf4.name
                and tostring(NPems23XbYCf4.name):gsub("`(%S)", ""):match("%S+")
            ) or "Unknown"
            NoGemsDrop = NoGemsDrop
            PinkGems = GetItemInfo("Pink Gemstone")
            CheckIgnore = IgnoreOther and 1 or 0
            BGemsID = SafeItemId("Infinity Gems") or BGemsID
            PGemsID = SafeItemId("Pink Gemstone") or PGemsID
            do
                local pYLCCTTw9i50B6Bd, n_6kb4_gyE = pcall(GetItemInfo, BGemsID or 0)
                Log(
                    "BGems item: "
                        .. ((pYLCCTTw9i50B6Bd and n_6kb4_gyE and n_6kb4_gyE.name) and tostring(n_6kb4_gyE.name) or "N/A")
                        .. " (ID "
                        .. tostring(BGemsID)
                        .. ")"
                )
            end
            if MOD then
            end
            if not PublicPNB then
                PrivateBFG = true
            end
            CheckBuff = AutoBuff and 1 or 0
            CheckRemote = AutoRemote and 1 or 0
            CheckGems = NoGemsDrop and 1 or 0
            StartTime = os and os.time() or 0
            Now = 1
            BlockSB = true
            reconnect = false
            wasOffline = false
            reconnectTries = 0
            Taking = false
            GetRemote = false
            CheatOff = false
            CheatOn = false
            CheatStopped = true
            Ghost = false
            MagW = false
            RemoveHooks()
            AddHook("OnDraw", "PNB_GUI", PNB_GUI)
            AddHook("onvariant", "bypass", BypassHook)
            ghost = true
            exitSent = false
            PASSED_BLOCKS = {}
            FAILED_BLOCKS = {}
            sUb6yqn2JRav(1000)
            if AutoBuyCheats then
                Log("Buying cheats...")
                SendPacket(2, "action|dialog_return\ndialog_name|buycheat\ndialog_name|cheats\nbuttonClicked|1\n")
                sUb6yqn2JRav(1000)
            end
            if BlockSB then
                BlockSB = false
                sUb6yqn2JRav(500)
                Log("Disabling radio (/radio)")
                SendPacket(2, "action|input\n|text|/radio")
                sUb6yqn2JRav(1000)
            end
            AddHook("onvariant", "onvariant", onvariant)
            sUb6yqn2JRav(1000)
            CheatTurnOff()
            Log(
                "Starting PNB | World: "
                    .. tostring(WorldName)
                    .. " | Account: "
                    .. tostring(Nick)
                    .. " | Magplants: "
                    .. #Mag
            )
            Log(
                "Position X: "
                    .. math.floor(pnbX)
                    .. ", Y: "
                    .. math.floor(pnbY)
                    .. " | Public: "
                    .. tostring(PublicPNB)
                    .. " | Vertical: "
                    .. tostring(VerticalPNB)
                    .. " | Mirror: "
                    .. tostring(MirrorPNB)
            )
            Log(
                "Bypass Login: "
                    .. tostring(BypassLogin)
                    .. " | Auto Remote: "
                    .. tostring(AutoRemote)
                    .. " | Webhook: "
                    .. tostring(WebhookPNB)
                    .. " | Take Consumable: "
                    .. tostring(TakeConsumable)
            )
            Log("PnB On Progress...")
            sUb6yqn2JRav(1000)
            if PublicPNB then
                SendPacket(2, "action|respawn\n")
                sUb6yqn2JRav(3000)
            end
            while ScriptRunning and RunToken == token do
                sUb6yqn2JRav(500)
                local bK1bYPGbJOIDW3jon, FEgeJc2KXrojD = pcall(function()
                    if EnsureInWorld() then
                        AutoPNB()
                    end
                end)
                if not bK1bYPGbJOIDW3jon then
                    Log("`4Loop error: " .. tostring(FEgeJc2KXrojD))
                    if Taking then
                        Taking = false
                        ReinstallOnvariant()
                    end
                    sUb6yqn2JRav(2000)
                end
            end
        end
    else
        Log("`5Turn On API MakeRequest & os for Webhook PNB")
    end
end
GUI_open = GUI_open == nil and true or GUI_open
ScriptRunning = false
StopRequested = StopRequested == nil and false or StopRequested
ConfigPath = ConfigPath or "CZG-PNB-SETTING.json"
local settings = {
    Android = false,
    Windows = false,
    BackgroundID = 12840,
    TakeMagFromBehind = true,
    VerticalPNB = false,
    AutoBuff = false,
    AutoRemote = false,
    ConsumeArroz = false,
    ConsumeClover = false,
    ConsumeSongpyeon = false,
    AutoBuyWL = false,
    ConvertBGL = false,
    ConvertDLBGL = false,
    AutoDonate = false,
    DonateX = 0,
    DonateY = 0,
    MaxGems = 400000,
    DelayTake = 1000,
    TakeConsumable = false,
    WorldConsume = "KASINO",
    AutoBuyConsumables = false,
    MaxPrice = 10,
    BuyAmount = 200,
    AutoBuyCheats = true,
    WebhookPNB = true,
    WebhookReconnect = true,
    WebhookUrl = "",
    DelayWebhook = 5,
    IgnoreOther = false,
    MirrorPNB = false,
    PublicPNB = false,
    BypassPaywall = false,
    BypassLogin = false,
    BypassWayBlock = false,
    SuckBgems = false,
    NoGemsDrop = true,
    AntiLag = false,
}
_G.WebhookPNB, _G.WebhookReconnect, _G.WebhookUrl = true, true, settings.WebhookUrl
_G.WorldConsume = settings.WorldConsume
for Yz32eHhhQeibzyf5d_, tBzgzSgr2giUNDxE in pairs(settings) do
    if _G[Yz32eHhhQeibzyf5d_] == nil then
        _G[Yz32eHhhQeibzyf5d_] = tBzgzSgr2giUNDxE
    end
end
if _G.VerticalPlant == nil then
    VerticalPlant = VerticalPNB
end
if _G.WebhookPTHT == nil then
    WebhookPTHT = WebhookPNB
end

local function serialize_table(data, indent)
    indent = (indent or "")
    local lines = { [1] = "return {\n" }
    local nextIndent = (indent .. "  ")
    for key, value in pairs(data) do
        local prefix = nil
        if ((type(key)) == "string") and ((key):match("^%a[%w_]*$")) then
            prefix = (key .. " = ")
        else
            prefix = ("[" .. ((tostring(key)) .. "] = "))
        end
        if (type(value)) == "number" then
            table.insert(lines, (nextIndent .. (prefix .. ((tostring(value)) .. ",\n"))))
        else
            if (type(value)) == "boolean" then
                table.insert(lines, (nextIndent .. (prefix .. (((value and "true") or "false") .. ",\n"))))
            else
                if (type(value)) == "string" then
                    local escaped = (((value):gsub("\\", "\\\\"))):gsub('"', '\\"')
                    table.insert(lines, (nextIndent .. (prefix .. ('"' .. (escaped .. '",\n')))))
                else
                    if (type(value)) == "table" then
                        local nestedLines = { [1] = "{\n" }
                        local nestedIndent = (nextIndent .. "  ")
                        for subKey, subValue in pairs(value) do
                            local subPrefix = (
                                (((type(subKey)) == "string") and ('["' .. (subKey .. '"] = ')))
                                or ("[" .. ((tostring(subKey)) .. "] = "))
                            )
                            if (type(subValue)) == "number" then
                                table.insert(
                                    nestedLines,
                                    (nestedIndent .. (subPrefix .. ((tostring(subValue)) .. ",\n")))
                                )
                            else
                                if (type(subValue)) == "boolean" then
                                    table.insert(
                                        nestedLines,
                                        (nestedIndent .. (subPrefix .. (((subValue and "true") or "false") .. ",\n")))
                                    )
                                else
                                    if (type(subValue)) == "string" then
                                        local subEscaped = (((subValue):gsub("\\", "\\\\"))):gsub('"', '\\"')
                                        table.insert(
                                            nestedLines,
                                            (nestedIndent .. (subPrefix .. ('"' .. (subEscaped .. '",\n'))))
                                        )
                                    else
                                        table.insert(
                                            nestedLines,
                                            (nestedIndent .. (subPrefix .. ('"' .. ((tostring(subValue)) .. '",\n'))))
                                        )
                                    end
                                end
                            end
                        end
                        table.insert(nestedLines, (nextIndent .. "},\n"))
                        table.insert(lines, (nextIndent .. (prefix .. (table.concat(nestedLines)))))
                    else
                        table.insert(lines, (nextIndent .. (prefix .. ('"' .. ((tostring(value)) .. '",\n')))))
                    end
                end
            end
        end
    end
    table.insert(lines, (indent .. "}\n"))
    return table.concat(lines)
end

local function ensure_dir(path)
    if not (os and os.execute) then
        return false
    end
    local directory = (path):match("^(.*)[/\\]")
    if (not directory) or (directory == "") then
        return true
    end
    local status = os.execute(('mkdir -p "%s"'):format(directory))
    if (status == 0) or (status == true) then
        return true
    end
    status = os.execute(('mkdir "%s"'):format(directory))
    return ((status == 0) or (status == true))
end

function DetectPlatform()
    local isWindows, isAndroid = false, false
    pcall(function()
        if (package and ((type(package.config)) == "string")) and (((package.config):sub(1, 1)) == "\\") then
            isWindows = true
        end
    end)
    pcall(function()
        if os and os.getenv then
            if ((os.getenv("LOCALAPPDATA")) or (os.getenv("USERPROFILE"))) or ((os.getenv("OS")) == "Windows_NT") then
                isWindows = true
            end
            if (os.getenv("ANDROID_ROOT")) or (os.getenv("ANDROID_DATA")) then
                isAndroid = true
            end
        end
    end)
    pcall(function()
        if io and io.open then
            local handle = io.open("/storage/emulated/0", "r")
            if handle then
                (handle):close()
                isAndroid = true
            end
        end
    end)
    if (not isWindows) and not isAndroid then
        local hasPlayerInfo = ((type(GetPlayerInfo)) == "function")
        local hasPlayerItems = ((type(GetPlayerItems)) == "function")
        if hasPlayerInfo and not hasPlayerItems then
            isWindows = true
        end
        if hasPlayerItems and not hasPlayerInfo then
            isAndroid = true
        end
    end
    if isWindows and not isAndroid then
        return "windows"
    end
    if isAndroid and not isWindows then
        return "android"
    end
    return nil
end

function EnsurePlatform(force)
    local androidSelected = ((Android and true) or false)
    local windowsSelected = ((Windows and true) or false)
    local platform = DetectPlatform()
    local ambiguous = (androidSelected == windowsSelected)
    local mismatch = (
        ((force and not ambiguous) and (platform ~= nil)) and ((platform == "android") ~= androidSelected)
    )
    if ambiguous or mismatch then
        if platform == "android" then
            Android, Windows = true, false
        else
            if platform == "windows" then
                Android, Windows = false, true
            else
                TextOverlay("`4Platform not detected. Tick Android OR Windows.")
                Log("`4Platform could not be detected automatically. Please tick Android OR Windows manually.")
                return false
            end
        end
        Log(("Platform detected: `2" .. (platform .. "`1 (checkbox adjusted automatically)")))
        TextOverlay(("`2Platform detected: " .. platform))
    end
    return true
end

local function get_save_paths(filename)
    local paths = {}
    filename = (filename or "CZG-PNB-SETTING.json")
    if Android then
        table.insert(paths, ("/storage/emulated/0/Android/media/com.rtsoft.growtopia/scripts/" .. filename))
        table.insert(paths, ("/sdcard/Android/media/com.rtsoft.growtopia/scripts/" .. filename))
        table.insert(paths, filename)
    end
    if Windows then
        local ok, appData = pcall(function()
            return os.getenv("LOCALAPPDATA")
        end)
        if (ok and appData) and (appData ~= "") then
            local configFile = (((appData):gsub("\\", "\\\\")) .. ("\\Growtopia\\scripts\\" .. filename))
            table.insert(paths, configFile)
        end
        table.insert(paths, filename)
    end
    if #paths == 0 then
        table.insert(paths, filename)
    end
    return paths
end

function SaveConfig(filePath)
    if not EnsurePlatform(false) then
        return false
    end
    filePath = filePath or ConfigPath or "CZG-PNB-SETTING.json"
    local EX2ZZD5pNonYnxRcx = {
        Android = Android,
        Windows = Windows,
        BackgroundID = BackgroundID,
        TakeMagFromBehind = TakeMagFromBehind,
        VerticalPNB = VerticalPNB,
        pnbX = pnbX,
        pnbY = pnbY,
        TelX = TelX,
        TelY = TelY,
        AutoBuff = AutoBuff,
        AutoRemote = AutoRemote,
        ConsumeArroz = ConsumeArroz,
        ConsumeClover = ConsumeClover,
        ConsumeSongpyeon = ConsumeSongpyeon,
        AutoBuyWL = AutoBuyWL,
        ConvertBGL = ConvertBGL,
        ConvertDLBGL = ConvertDLBGL,
        AutoDonate = AutoDonate,
        DonateX = DonateX,
        DonateY = DonateY,
        MaxGems = MaxGems,
        DelayTake = DelayTake,
        TakeConsumable = TakeConsumable,
        WorldConsume = WorldConsume,
        AutoBuyConsumables = AutoBuyConsumables,
        MaxPrice = MaxPrice,
        BuyAmount = BuyAmount,
        AutoBuyCheats = AutoBuyCheats,
        WebhookPNB = WebhookPNB,
        WebhookReconnect = WebhookReconnect,
        WebhookUrl = WebhookUrl,
        DelayWebhook = DelayWebhook,
        IgnoreOther = IgnoreOther,
        MirrorPNB = MirrorPNB,
        PublicPNB = PublicPNB,
        BypassPaywall = BypassPaywall,
        BypassLogin = BypassLogin,
        BypassWayBlock = BypassWayBlock,
        SuckBgems = SuckBgems,
        NoGemsDrop = NoGemsDrop,
        AntiLag = AntiLag,
    }
    local fY_7122fveJ = serialize_table(EX2ZZD5pNonYnxRcx)
    local Ctn7pmY4XsGik4h5 = get_save_paths(filePath)
    local Ou3eBybwaUR0WjXw3c
    for AH235_g1Qlncvfv2Ur, bjtG8e3VS5u16_s in ipairs(Ctn7pmY4XsGik4h5) do
        local T9u59V12CLxv5kdz, nO63aRD7mbLi9ZrP0, S986l_ZUr3G = pcall(io.open, bjtG8e3VS5u16_s, "w")
        if T9u59V12CLxv5kdz and not nO63aRD7mbLi9ZrP0 then
            pcall(ensure_dir, bjtG8e3VS5u16_s)
            T9u59V12CLxv5kdz, nO63aRD7mbLi9ZrP0, S986l_ZUr3G = pcall(io.open, bjtG8e3VS5u16_s, "w")
        end
        if not T9u59V12CLxv5kdz then
            S986l_ZUr3G = nO63aRD7mbLi9ZrP0
            nO63aRD7mbLi9ZrP0 = nil
        end
        if not nO63aRD7mbLi9ZrP0 then
            Ou3eBybwaUR0WjXw3c = tostring(S986l_ZUr3G or "io.open failed")
        else
            local cOWC0na7lCcSRFmY, Lr870gAA9fyI0h8TB = pcall(function()
                nO63aRD7mbLi9ZrP0:write(fY_7122fveJ)
                nO63aRD7mbLi9ZrP0:close()
            end)
            if cOWC0na7lCcSRFmY then
                if TextOverlay then
                    TextOverlay("`2Config saved: " .. tostring(bjtG8e3VS5u16_s))
                end
                Log("SaveConfig -> " .. tostring(bjtG8e3VS5u16_s))
                return true
            else
                Ou3eBybwaUR0WjXw3c = tostring(Lr870gAA9fyI0h8TB or "write failed")
            end
        end
    end
    if TextOverlay then
        TextOverlay("`4Failed save config: " .. (Ou3eBybwaUR0WjXw3c or "unknown"))
    end
    Log("SaveConfig error: " .. tostring(Ou3eBybwaUR0WjXw3c))
    return false
end

function LoadConfig(filePath)
    if not EnsurePlatform(false) then
        return false
    end
    filePath = filePath or ConfigPath or "CZG-PNB-SETTING.json"
    local H3FGyRBkn35 = get_save_paths(filePath)
    local x5rThVCCQW4 = {
        "/storage/emulated/0/Android/media/com.rtsoft.growtopia/scripts/" .. filePath,
        "/sdcard/Android/media/com.rtsoft.growtopia/scripts/" .. filePath,
    }
    for _g0mMOuk7jVgM3, riQFgzwuN2JF in ipairs(x5rThVCCQW4) do
        table.insert(H3FGyRBkn35, riQFgzwuN2JF)
    end
    for SpcBaX5cmMXbheR06, i2iuK2JVE1 in ipairs(H3FGyRBkn35) do
        local b07k430ju_PrB02xd, BobU3vC2GwwRc9 = pcall(io.open, i2iuK2JVE1, "r")
        if not b07k430ju_PrB02xd then
            BobU3vC2GwwRc9 = nil
        end
        if BobU3vC2GwwRc9 then
            BobU3vC2GwwRc9:close()
            local BhPz9tfN7Ec0, Q2g3CsC7yz6CYYB = pcall(function()
                return dofile(i2iuK2JVE1)
            end)
            if BhPz9tfN7Ec0 and type(Q2g3CsC7yz6CYYB) == "table" then
                local loadedConfig = Q2g3CsC7yz6CYYB
                Android = pick(loadedConfig.Android, Android)
                Windows = pick(loadedConfig.Windows, Windows)
                BackgroundID = pick(loadedConfig.BackgroundID, BackgroundID)
                TakeMagFromBehind = pick(loadedConfig.TakeMagFromBehind, TakeMagFromBehind)
                VerticalPNB = pick(loadedConfig.VerticalPNB, VerticalPNB)
                pnbX = (loadedConfig.pnbX ~= nil) and toint(loadedConfig.pnbX) or pnbX
                pnbY = (loadedConfig.pnbY ~= nil) and toint(loadedConfig.pnbY) or pnbY
                TelX = (loadedConfig.TelX ~= nil) and toint(loadedConfig.TelX) or TelX
                TelY = (loadedConfig.TelY ~= nil) and toint(loadedConfig.TelY) or TelY
                AutoBuff = pick(loadedConfig.AutoBuff, AutoBuff)
                AutoRemote = pick(loadedConfig.AutoRemote, AutoRemote)
                ConsumeArroz = pick(loadedConfig.ConsumeArroz, ConsumeArroz)
                ConsumeClover = pick(loadedConfig.ConsumeClover, ConsumeClover)
                ConsumeSongpyeon = pick(loadedConfig.ConsumeSongpyeon, ConsumeSongpyeon)
                AutoBuyWL = pick(loadedConfig.AutoBuyWL, AutoBuyWL)
                ConvertBGL = pick(loadedConfig.ConvertBGL, ConvertBGL)
                ConvertDLBGL = pick(loadedConfig.ConvertDLBGL, ConvertDLBGL)
                AutoDonate = pick(loadedConfig.AutoDonate, AutoDonate)
                DonateX = pick(loadedConfig.DonateX, DonateX)
                DonateY = pick(loadedConfig.DonateY, DonateY)
                MaxGems = pick(loadedConfig.MaxGems, MaxGems)
                DelayTake = pick(loadedConfig.DelayTake, DelayTake)
                TakeConsumable = pick(loadedConfig.TakeConsumable, TakeConsumable)
                WorldConsume = pick(loadedConfig.WorldConsume, WorldConsume)
                AutoBuyConsumables = pick(loadedConfig.AutoBuyConsumables, AutoBuyConsumables)
                MaxPrice = pick(loadedConfig.MaxPrice, MaxPrice)
                BuyAmount = pick(loadedConfig.BuyAmount, BuyAmount)
                AutoBuyCheats = pick(loadedConfig.AutoBuyCheats, AutoBuyCheats)
                WebhookPNB = pick(loadedConfig.WebhookPNB, WebhookPNB)
                WebhookReconnect = pick(loadedConfig.WebhookReconnect, WebhookReconnect)
                WebhookUrl = pick(loadedConfig.WebhookUrl, WebhookUrl)
                DelayWebhook = pick(loadedConfig.DelayWebhook, DelayWebhook)
                IgnoreOther = pick(loadedConfig.IgnoreOther, IgnoreOther)
                MirrorPNB = pick(loadedConfig.MirrorPNB, MirrorPNB)
                PublicPNB = pick(loadedConfig.PublicPNB, PublicPNB)
                BypassPaywall = pick(loadedConfig.BypassPaywall, BypassPaywall)
                BypassLogin = pick(loadedConfig.BypassLogin, BypassLogin)
                BypassWayBlock = pick(loadedConfig.BypassWayBlock, BypassWayBlock)
                SuckBgems = pick(loadedConfig.SuckBgems, SuckBgems)
                NoGemsDrop = pick(loadedConfig.NoGemsDrop, NoGemsDrop)
                AntiLag = pick(loadedConfig.AntiLag, AntiLag)
                EnsurePlatform(true)
                CheckIgnore = IgnoreOther and 1 or 0
                Log(
                    ("Config values -> PublicPNB=%s, BypassPaywall=%s, BypassWayBlock=%s, BypassLogin=%s, Webhook=%s"):format(
                        tostring(PublicPNB),
                        tostring(BypassPaywall),
                        tostring(BypassWayBlock),
                        tostring(BypassLogin),
                        tostring(WebhookPNB)
                    )
                )
                if TextOverlay then
                    TextOverlay("`2Config loaded: " .. tostring(i2iuK2JVE1))
                end
                Log("LoadConfig -> " .. tostring(i2iuK2JVE1))
                if type(ApplyGUI) == "function" then
                    ApplyGUI()
                end
                return true
            else
                if TextOverlay then
                    TextOverlay("`4Invalid config format: " .. tostring(i2iuK2JVE1))
                end
            end
        end
    end
    if TextOverlay then
        TextOverlay("`4Config not found Please Check Name Config.")
    end
    return false
end

local function applySettings()
    for settingName, settingValue in pairs(settings) do
        _G[settingName] = settingValue
    end
    VerticalPlant = VerticalPNB
    WebhookPTHT = WebhookPNB
    WebhookReconnect = WebhookReconnect
    CheckIgnore = IgnoreOther and 1 or 0
    EnsurePlatform(true)
    y53lN4rI2zkH6teLLU()
    ActiveLag()
    Log("Defaults restored")
    if TextOverlay then
        TextOverlay("`2Defaults restored")
    end
end

local function RecalcMag()
    local ok, err = pcall(function()
        local positions = {}
        if GetTile and GetMag then
            if GetTile(209, 0) then
                positions = GetMag(209, 209)
            else
                if GetTile(199, 0) then
                    positions = GetMag(199, 199)
                else
                    if GetTile(149, 0) then
                        positions = GetMag(149, 149)
                    else
                        if GetTile(99, 0) then
                            positions = GetMag(99, 59)
                        else
                            if GetTile(29, 0) then
                                positions = GetMag(29, 29)
                            else
                                positions = {}
                            end
                        end
                    end
                end
            end
        else
            positions = {}
            for row = 0, 209, 1 do
                for col = 0, 209, 1 do
                    local tile = (GetTile and (GetTile(col, row)))
                    if (tile and (tile.fg == 5638)) and (tile.bg == BackgroundID) then
                        table.insert(positions, { x = col, y = row })
                    end
                end
            end
        end
        Mag = (positions or {})
        Now = 1
        if TextOverlay then
            TextOverlay(("`2Mag recalculated: " .. (tostring(#Mag))))
        end
        Log(("RecalcMag -> " .. ((tostring(#Mag)) .. (" magplants found (bg=" .. ((tostring(BackgroundID)) .. ")")))))
        return #Mag
    end)
    if not ok then
        Log(("RecalcMag error: " .. (tostring(err))))
    end
end

function ApplyGUI()
    Android = Android and true or false
    Windows = Windows and true or false
    BackgroundID = tonumber(BackgroundID) or settings.BackgroundID
    TakeMagFromBehind = TakeMagFromBehind and true or false
    VerticalPNB = VerticalPNB and true or false
    VerticalPlant = VerticalPNB
    AutoBuyWL = AutoBuyWL and true or false
    ConvertBGL = ConvertBGL and true or false
    ConvertDLBGL = ConvertDLBGL and true or false
    AutoDonate = AutoDonate and true or false
    DonateX = tonumber(DonateX) or settings.DonateX
    DonateY = tonumber(DonateY) or settings.DonateY
    MaxGems = tonumber(MaxGems) or settings.MaxGems
    DelayTake = tonumber(DelayTake) or settings.DelayTake
    TakeConsumable = TakeConsumable and true or false
    WorldConsume = tostring(WorldConsume or "")
    AutoBuyConsumables = AutoBuyConsumables and true or false
    MaxPrice = tonumber(MaxPrice) or settings.MaxPrice
    BuyAmount = tonumber(BuyAmount) or settings.BuyAmount
    AutoBuyCheats = AutoBuyCheats and true or false
    WebhookPNB = WebhookPNB and true or false
    WebhookReconnect = WebhookReconnect and true or false
    WebhookPTHT = WebhookPNB
    WebhookUrl = tostring(WebhookUrl or "")
    DelayWebhook = tonumber(DelayWebhook) or 5
    IgnoreOther = IgnoreOther and true or false
    MirrorPNB = MirrorPNB and true or false
    PublicPNB = PublicPNB and true or false
    BypassPaywall = BypassPaywall and true or false
    BypassWayBlock = BypassWayBlock and true or false
    BypassLogin = BypassLogin and true or false
    SuckBgems = SuckBgems and true or false
    NoGemsDrop = NoGemsDrop and true or false
    AntiLag = AntiLag and true or false
    pnbX = tonumber(pnbX) or pnbX
    pnbY = tonumber(pnbY) or pnbY
    TelX = tonumber(TelX) or TelX
    TelY = tonumber(TelY) or TelY
    CheckIgnore = IgnoreOther and 1 or 0
    CheckBuff = AutoBuff and 1 or 0
    CheckRemote = AutoRemote and 1 or 0
    CheckGems = NoGemsDrop and 1 or 0
    RecalcMag()
    y53lN4rI2zkH6teLLU()
    ActiveLag()
    if TextOverlay then
        TextOverlay("`2GUI applied to script settings")
    end
    Log("ApplyGUI -> settings applied")
end

function PNB_GUI()
    GUI_open = GUI_open == nil and true or GUI_open
    local windowOpen = ImGui.Begin("CZG PNB")
    if not windowOpen then
        ImGui.End()
        return
    end
    ImGui.Text("Platform Selection:")
    local changedAndroid, newAndroid = ImGui.Checkbox("Android", Android)
    if changedAndroid then
        Android = newAndroid
        if Android then
            Windows = false
        end
    end
    ImGui.SameLine()
    local changedWindows, newWindows = ImGui.Checkbox("Windows", Windows)
    if changedWindows then
        Windows = newWindows
        if Windows then
            Android = false
        end
    end
    ImGui.Separator()
    ImGui.Text("Config File:")
    local changedConfigPath, newConfigPath = ImGui.InputText("##configpath", ConfigPath or "", 256)
    if changedConfigPath then
        ConfigPath = newConfigPath
    end
    ImGui.SameLine()
    if ImGui.Button("Save") then
        Safe("SaveConfig", SaveConfig, ConfigPath)
    end
    ImGui.SameLine()
    if ImGui.Button("Load") then
        Safe("LoadConfig", LoadConfig, ConfigPath)
    end
    ImGui.SameLine()
    if ImGui.Button("Defaults") then
        Safe("ResetDefaults", applySettings)
    end
    ImGui.Separator()
    if ImGui.BeginTabBar("MainTabs") then
        if ImGui.BeginTabItem("General Settings") then
            ImGui.Text("Magplant & Background")
            local changedBackgroundID, newBackgroundID = ImGui.InputInt("BackgroundID", BackgroundID or 0)
            if changedBackgroundID then
                BackgroundID = newBackgroundID
            end
            ImGui.Separator()
            ImGui.Text("Mode Magplant")
            local Rg9XnC0m8qsV2b, dC20NcVE55sNsQLo =
                ImGui.Checkbox("Auto Magplant Remote", AutoRemote == nil and false or AutoRemote)
            if Rg9XnC0m8qsV2b then
                AutoRemote = dC20NcVE55sNsQLo
                CheckRemote = AutoRemote and 1 or 0
            end
            local xJ4LU2rzbAEx, Om8ZI7BOH6AfG =
                ImGui.Checkbox("Take Magplant From Behind", TakeMagFromBehind == nil and true or TakeMagFromBehind)
            if xJ4LU2rzbAEx then
                TakeMagFromBehind = Om8ZI7BOH6AfG
            end
            ImGui.Separator()
            ImGui.Text("Mode PNB")
            local Lo9Fh1hCEGTZe2A8Cg, yr01M2fiuN3tixs9NF =
                ImGui.Checkbox("VerticalPNB (Mneck)", VerticalPNB == nil and false or VerticalPNB)
            if Lo9Fh1hCEGTZe2A8Cg then
                VerticalPNB = yr01M2fiuN3tixs9NF
                VerticalPlant = yr01M2fiuN3tixs9NF
            end
            local wA5BBj9SMPMdhfjZv, ml8rd5DprA5BXJw =
                ImGui.Checkbox("PublicPNB", PublicPNB == nil and false or PublicPNB)
            if wA5BBj9SMPMdhfjZv then
                PublicPNB = ml8rd5DprA5BXJw
            end
            ImGui.Separator()
            ImGui.Text("Mode Bypass")
            local hvOnFQZtj0k0mpHX, CBU0o5c9hm =
                ImGui.Checkbox("Bypass Paywall", BypassPaywall == nil and false or BypassPaywall)
            if hvOnFQZtj0k0mpHX then
                BypassPaywall = CBU0o5c9hm
                y53lN4rI2zkH6teLLU()
            end
            local N1HHGwlfw91Dgu, XxD6hQI0WtCYEs =
                ImGui.Checkbox("Bypass One-Way Block", BypassWayBlock == nil and false or BypassWayBlock)
            if N1HHGwlfw91Dgu then
                BypassWayBlock = XxD6hQI0WtCYEs
                y53lN4rI2zkH6teLLU()
            end
            local x0hx9Tjb_YzRZsKA, o4vyRPIPPrmXxP =
                ImGui.Checkbox("Bypass Login", BypassLogin == nil and false or BypassLogin)
            if x0hx9Tjb_YzRZsKA then
                BypassLogin = o4vyRPIPPrmXxP
                IsBypassLogin = true
            end
            ImGui.Separator()
            ImGui.Text("Bypass Login - Settings")
            ImGui.Text("Choose An Account:")
            if next(xbnXc60P22sj) == nil then
                ImGui.Text("N/A - Account not found")
                ImGui.Text("Accounts are only recorded on login. Click Setting Now, then log in again.")
            else
                for B8IcwLddhNv in pairs(xbnXc60P22sj) do
                    logged = (pmLeMu9EdDXYL585M == B8IcwLddhNv)
                    statusText = logged and "(Bypass Running)"
                        or "(Bypass Not Running - Click The Login as ... To Working.)"
                    if ImGui.Button("Login as " .. B8IcwLddhNv) then
                        if not ScriptRunning then
                            TextOverlay("`4Please Start The Script First.")
                        else
                            RunThread(function()
                                Safe("login", login, B8IcwLddhNv)
                            end)
                        end
                    end
                    ImGui.SameLine()
                    ImGui.Text("UID: " .. B8IcwLddhNv .. " " .. statusText)
                end
            end
            if ImGui.Button("Setting Now (Disconnect & Re-login)") then
                SettingNow()
            end
            ImGui.Separator()
            ImGui.Text("Positions (PNB)")
            local changedpnbX, newpnbX = ImGui.InputInt("pnbX", pnbX or 0)
            if changedpnbX then
                pnbX = newpnbX
            end
            local changedpnbY, newpnbY = ImGui.InputInt("pnbY", pnbY or 0)
            if changedpnbY then
                pnbY = newpnbY
            end
            if ImGui.Button("Capture current PNB pos (pnbX,pnbY)") then
                if GetLocal and GetLocal() and GetLocal().pos then
                    pnbX = GetLocal().pos.x // 32
                    pnbY = GetLocal().pos.y // 32
                    TextOverlay("`2PNB Pos saved: X=" .. tostring(pnbX) .. " Y=" .. tostring(pnbY))
                else
                    TextOverlay("`4Can't access local pos")
                end
            end
            ImGui.EndTabItem()
        end
        if ImGui.BeginTabItem("Convert") then
            ImGui.Text("Positions (TELEPHONE)")
            local changedTelX, newTelX = ImGui.InputInt("TelX", TelX or 0)
            if changedTelX then
                TelX = newTelX
            end
            local changedTelY, newTelY = ImGui.InputInt("TelY", TelY or 0)
            if changedTelY then
                TelY = newTelY
            end
            if ImGui.Button("Capture current TEL pos (TelX,TelY)") then
                if GetLocal and GetLocal() and GetLocal().pos then
                    TelX = GetLocal().pos.x // 32
                    TelY = GetLocal().pos.y // 32
                    TextOverlay("`2TEL Pos saved: X=" .. tostring(TelX) .. " Y=" .. tostring(TelY))
                else
                    TextOverlay("`4Can't access local pos")
                end
            end
            ImGui.Separator()
            ImGui.Text("Conversion & Timing")
            local h80cKD9ap6eYn, hJZ6_n33TgG2v2pc =
                ImGui.Checkbox("Auto Buy WL", AutoBuyWL == nil and false or AutoBuyWL)
            if h80cKD9ap6eYn then
                AutoBuyWL = hJZ6_n33TgG2v2pc
            end
            local uuh1POb4Olw_DCGL, coMdHHOBjbjXhd9Uuh =
                ImGui.Checkbox("Convert BGL", ConvertBGL == nil and false or ConvertBGL)
            if uuh1POb4Olw_DCGL then
                ConvertBGL = coMdHHOBjbjXhd9Uuh
            end
            local gQyA9KsRlKx7, hTHZPUt64t0CZ2euvO =
                ImGui.Checkbox("Convert DL to BGL", ConvertDLBGL == nil and false or ConvertDLBGL)
            if gQyA9KsRlKx7 then
                ConvertDLBGL = hTHZPUt64t0CZ2euvO
            end
            local changedMaxGems, newMaxGems = ImGui.InputInt("Max Earn Gems (Auto Convert)", MaxGems or 400000)
            if changedMaxGems then
                MaxGems = math.max(0, newMaxGems)
            end
            ImGui.EndTabItem()
        end
        if ImGui.BeginTabItem("Donate") then
            ImGui.Text("Auto Donate")
            local lY6Be80QEoLz, uuF_JOWlmgGz2h =
                ImGui.Checkbox("Auto Donate BGL", AutoDonate == nil and false or AutoDonate)
            if lY6Be80QEoLz then
                AutoDonate = uuF_JOWlmgGz2h
            end
            local changedDonateX, newDonateX = ImGui.InputInt("DonateX", DonateX or 0)
            if changedDonateX then
                DonateX = newDonateX
            end
            local changedDonateY, newDonateY = ImGui.InputInt("DonateY", DonateY or 0)
            if changedDonateY then
                DonateY = newDonateY
            end
            if ImGui.Button("Capture current Donate pos (DonateX,DonateY)") then
                if GetLocal and GetLocal() and GetLocal().pos then
                    DonateX = GetLocal().pos.x // 32
                    DonateY = GetLocal().pos.y // 32
                    TextOverlay("`2Donate Pos saved: X=" .. tostring(DonateX) .. " Y=" .. tostring(DonateY))
                else
                    TextOverlay("`4Can't access local pos")
                end
            end
            ImGui.EndTabItem()
        end
        if ImGui.BeginTabItem("Consume") then
            ImGui.Text("Auto Cheat (Buff)")
            local G25Jc6Sbed1N, D_zEaRaZ178GWjTxC =
                ImGui.Checkbox("Auto Buff (Consume)", AutoBuff == nil and false or AutoBuff)
            if G25Jc6Sbed1N then
                AutoBuff = D_zEaRaZ178GWjTxC
                CheckBuff = AutoBuff and 1 or 0
            end
            ImGui.Separator()
            ImGui.Text("Auto Consumable (auto eat)")
            local yOjGSuUB2Tjh, p5BjeRssdcRXsXa =
                ImGui.Checkbox("ConsumeArroz", ConsumeArroz == nil and false or ConsumeArroz)
            if yOjGSuUB2Tjh then
                ConsumeArroz = p5BjeRssdcRXsXa
            end
            local Txa14mvjuHa0P, NCEARrGsQv9 =
                ImGui.Checkbox("ConsumeClover", ConsumeClover == nil and false or ConsumeClover)
            if Txa14mvjuHa0P then
                ConsumeClover = NCEARrGsQv9
            end
            local kGxBch65N75lO, Pj8__G5cEGj =
                ImGui.Checkbox("ConsumeSongpyeon", ConsumeSongpyeon == nil and false or ConsumeSongpyeon)
            if kGxBch65N75lO then
                ConsumeSongpyeon = Pj8__G5cEGj
            end
            ImGui.Separator()
            ImGui.Text("Auto Take Consumable")
            local ozn0qf6SBSfz5W, RvWx1w4YiRKm5QU9e =
                ImGui.Checkbox("TakeConsumable (auto pickup/eat)", TakeConsumable == nil and false or TakeConsumable)
            if ozn0qf6SBSfz5W then
                TakeConsumable = RvWx1w4YiRKm5QU9e
            end
            local changedWorldConsume, newWorldConsume = ImGui.InputText("World Consume", WorldConsume or "", 256)
            if changedWorldConsume then
                WorldConsume = newWorldConsume
            end
            ImGui.Separator()
            ImGui.Text("Auto Buy Consumable")
            local NhuDobL4kw11dfpC, LOoxIwq20OX95I6 = ImGui.Checkbox(
                "AutoBuyConsumable (auto buy from vending)",
                AutoBuyConsumables == nil and false or AutoBuyConsumables
            )
            if NhuDobL4kw11dfpC then
                AutoBuyConsumables = LOoxIwq20OX95I6
                TakeConsumable = true
            end
            ImGui.Text("Max Price (VENDING)")
            local changedMaxPrice, newMaxPrice = ImGui.InputInt("Max Price", MaxPrice or 10)
            if changedMaxPrice then
                MaxPrice = newMaxPrice
            end
            ImGui.Text("Buy Count (minimum buy)")
            local changedBuyAmount, newBuyAmount = ImGui.InputInt("Buy Count", BuyAmount or 200)
            if changedBuyAmount then
                BuyAmount = newBuyAmount
            end
            ImGui.EndTabItem()
        end
        if ImGui.BeginTabItem("Other") then
            ImGui.Text("Optional Setting")
            local QPeu2nhvugPpHWjIpg, qV44ILpwBwcd =
                ImGui.Checkbox("Auto Buy Cheats", AutoBuyCheats == nil and true or AutoBuyCheats)
            if QPeu2nhvugPpHWjIpg then
                AutoBuyCheats = qV44ILpwBwcd
            end
            local A81fOHE7LEQ9zq, yy0qE9_9h9M =
                ImGui.Checkbox("Auto Suck Bgems (auto suck black gems)", SuckBgems == nil and false or SuckBgems)
            if A81fOHE7LEQ9zq then
                SuckBgems = yy0qE9_9h9M
            end
            local VsRor5TS9XUG3SF, gi27duDyi7zHcUvl =
                ImGui.Checkbox("No Gems Drop (prevent gem drop)", NoGemsDrop == nil and false or NoGemsDrop)
            if VsRor5TS9XUG3SF then
                NoGemsDrop = gi27duDyi7zHcUvl
                CheckGems = NoGemsDrop and 1 or 0
            end
            local H9Xx6Tj67AhvT6, U8via4JzVzW =
                ImGui.Checkbox("Ignore Other (ignore other players)", IgnoreOther == nil and false or IgnoreOther)
            if H9Xx6Tj67AhvT6 then
                IgnoreOther = U8via4JzVzW
                CheckIgnore = IgnoreOther and 1 or 0
            end
            local changedMirrorPNB, newMirrorPNB = ImGui.Checkbox("Mirror PNB", MirrorPNB == nil and false or MirrorPNB)
            if changedMirrorPNB then
                MirrorPNB = newMirrorPNB
            end
            ImGui.EndTabItem()
        end
        if ImGui.BeginTabItem("Webhook") then
            ImGui.Text("Webhook")
            local piByUL7bR75, KEvVZtDjb610R =
                ImGui.Checkbox("Enable Webhook", WebhookPNB == nil and true or WebhookPNB)
            if piByUL7bR75 then
                WebhookPNB = KEvVZtDjb610R
                WebhookPTHT = KEvVZtDjb610R
            end
            local IU8oid6mJimjw2s, qXZUO_vp8UVj9zbEi1 =
                ImGui.Checkbox("Webhook Reconnect", WebhookReconnect == nil and false or WebhookReconnect)
            if IU8oid6mJimjw2s then
                WebhookReconnect = qXZUO_vp8UVj9zbEi1
            end
            local changedWebhookUrl, newWebhookUrl = ImGui.InputText("Webhook URL", WebhookUrl or "", 256)
            if changedWebhookUrl then
                WebhookUrl = newWebhookUrl
            end
            local i8rJ5povHD8h, xgnr7duO_x1m =
                ImGui.InputText("Delay Webhook (minutes)", tostring(DelayWebhook or 5), 256)
            if i8rJ5povHD8h then
                DelayWebhook = tonumber(xgnr7duO_x1m) or DelayWebhook
            end
            ImGui.EndTabItem()
        end
        if ImGui.BeginTabItem("Status (Run & Stop)") then
            ImGui.Text("Anti Lag & FPS Settings")
            local f4NclzzBgghs, g4M4chevuyF6Qv =
                ImGui.Checkbox("AntiLag (Reduce Lag)", AntiLag == nil and false or AntiLag)
            if f4NclzzBgghs then
                AntiLag = g4M4chevuyF6Qv
                ActiveLag()
            end
            if ImGui.Button("15 FPS") then
                SafeFPS(15)
            end
            ImGui.SameLine()
            if ImGui.Button("20 FPS") then
                SafeFPS(20)
            end
            ImGui.SameLine()
            if ImGui.Button("30 FPS") then
                SafeFPS(30)
            end
            ImGui.SameLine()
            if ImGui.Button("60 FPS") then
                SafeFPS(60)
            end
            ImGui.Separator()
            ImGui.Text("Start / Stop Script")
            if ImGui.Button("Start PNB") then
                if not ScriptRunning then
                    if not EnsurePlatform(true) then
                    elseif not BypassReady() then
                    else
                        StopRequested = false
                        ScriptRunning = true
                        if type(StartPNB) == "function" then
                            Safe("ApplyGUI", ApplyGUI)
                            RunToken = RunToken + 1
                            local QFrClnm5tD_j0owCf7 = RunToken
                            RunThread(function()
                                local windowOpen, err = pcall(StartPNB, QFrClnm5tD_j0owCf7)
                                if not windowOpen then
                                    Log("`4PNB crashed: " .. tostring(err))
                                    TextOverlay("`4PNB crashed, check console")
                                end
                                if RunToken == QFrClnm5tD_j0owCf7 then
                                    ScriptRunning = false
                                    Log("`9PNB stopped.")
                                end
                            end)
                        else
                            TextOverlay("`4StartPNB() is not available in this script")
                            ScriptRunning = false
                        end
                    end
                else
                    TextOverlay("`9Script already running")
                end
            end
            ImGui.SameLine()
            if ImGui.Button("Stop PNB") then
                if ScriptRunning then
                    StopRequested = true
                    ScriptRunning = false
                    GetRemote = false
                    CheatOn = false
                    RunToken = RunToken + 1
                    RemoveHooks()
                    AddHook("OnDraw", "PNB_GUI", PNB_GUI)
                    AddHook("onvariant", "bypass", BypassHook)
                    Log("`4Stop requested! PNB stopped.")
                    TextOverlay("`4Stop requested")
                else
                    TextOverlay("`9Script not running")
                end
            end
            ImGui.Separator()
            ImGui.Text("Status: " .. (ScriptRunning and "Running" or "Stopped"))
            ImGui.Text("Config path: " .. tostring(ConfigPath))
            ImGui.Text(
                ("pnbX: %s  pnbY: %s  TelX: %s  TelY: %s  MagCount: %s"):format(
                    tostring(pnbX or "-"),
                    tostring(pnbY or "-"),
                    tostring(TelX or "-"),
                    tostring(TelY or "-"),
                    tostring(type(Mag) == "table" and #Mag or 0)
                )
            )
            ImGui.EndTabItem()
        end
        ImGui.EndTabBar()
    end
    ImGui.End()
end
AddHook("OnDraw", "PNB_GUI", PNB_GUI)
EnsurePlatform(true)
LoadConfig(ConfigPath)

end
-- ===== AKHIR CZG PNB =====


-- ================= DAFTAR SCRIPT (edit di sini) =================
-- Folder tempat file script lain. Isi path lengkap kalau file tidak ketemu,
-- contoh: "C:/BotHax/scripts/"  (akhiri dengan /)
local FOLDER = ""

local SCRIPTS = {
  {name = "FREE SCRIPT (semua fitur)", run = runFreeScript},
  {name = "Auto Geiger", run = runGeiger},
  {name = "CZG PTHT", run = runPTHT},
  {name = "CZG SB", run = runSB},
  {name = "CZG PNB", run = runPNB},
  -- {name = "Nama Script", file = "nama_file.lua"},
}

-- ================= LOADER (tidak perlu diubah) =================
local chosen, running = nil, false

local function msg(text)
  if type(LogToConsole) == "function" then pcall(LogToConsole, "`9[Loader] `o" .. text) end
end

local function loadScript(entry)
  if entry.run then return entry.run end
  local f = io.open(FOLDER .. entry.file, "r")
  if not f then return nil, "file tidak ditemukan: " .. FOLDER .. entry.file end
  local source = f:read("*a")
  f:close()
  local compile = loadstring or load
  if not compile then return nil, "executor tidak mendukung load/loadstring" end
  return compile(source, "@" .. entry.file)
end

local function choose(i)
  if running or chosen then return end
  if SCRIPTS[i] then chosen = i else msg("`4Nomor " .. tostring(i) .. " tidak ada") end
end

local drawSource = nil   -- nama event gambar berbeda antar executor
local function drawMenu(source)
  drawSource = drawSource or source
  if source ~= drawSource then return end
  if chosen or running or not (ImGui and ImGui.Begin) then return end
  ImGui.Begin("Pilih Script")
  for i, s in ipairs(SCRIPTS) do
    if ImGui.Button(i .. ". " .. s.name) then choose(i) end
  end
  ImGui.End()
end

local function onChat(_, packet)
  local n = tostring(packet):match("|text|/run%s+(%d+)")
  if n and not running then
    choose(tonumber(n))
    return true
  end
  return false
end

local function removeLoaderHooks()
  pcall(RemoveHook, "loader_draw")
  pcall(RemoveHook, "loader_draw2")
  pcall(RemoveHook, "loader_chat")
end

removeLoaderHooks()
pcall(AddHook, "OnDraw", "loader_draw", function() drawMenu("OnDraw") end)
pcall(AddHook, "draw", "loader_draw2", function() drawMenu("draw") end)
pcall(AddHook, "OnSendPacket", "loader_chat", onChat)

RunThread(function()
  msg("Pilih script di menu, atau ketik /run <nomor>")
  for i, s in ipairs(SCRIPTS) do msg(i .. ". " .. s.name) end

  while not running do
    while not chosen do Sleep(200) end
    local entry = SCRIPTS[chosen]
    local fn, err = loadScript(entry)
    if fn then
      running = true
      removeLoaderHooks()
      msg("`2Menjalankan " .. entry.name)
      local ok, e = pcall(fn)
      if not ok then msg("`4Error: " .. tostring(e)) end
    else
      msg("`4" .. tostring(err))
      chosen = nil
    end
  end
end)
