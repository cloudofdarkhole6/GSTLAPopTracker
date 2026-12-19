DJINN_MAPPING = {
    [48] = "venus_0",
    [49] = "venus_13",
    [50] = "venus_14",
    [51] = "venus_15",
    [52] = "venus_16",
    [53] = "venus_17",
    [54] = "venus_6",
    [55] = "venus_10",
    [56] = "venus_11",
    [57] = "venus_2",
    [58] = "venus_3",
    [59] = "venus_5",
    [60] = "venus_4",
    [61] = "venus_12",
    [62] = "venus_8",
    [63] = "venus_9",
    [64] = "venus_7",
    [65] = "venus_1",
    [68] = "mercury_0",
    [69] = "mercury_11",
    [70] = "mercury_12",
    [71] = "mercury_13",
    [72] = "mercury_14",
    [73] = "mercury_15",
    [74] = "mercury_6",
    [75] = "mercury_1",
    [76] = "mercury_9",
    [77] = "mercury_16",
    [78] = "mercury_17",
    [79] = "mercury_10",
    [80] = "mercury_3",
    [81] = "mercury_4",
    [82] = "mercury_5",
    [83] = "mercury_7",
    [84] = "mercury_8",
    [85] = "mercury_2",
    [88] = "mars_0",
    [89] = "mars_13",
    [90] = "mars_14",
    [91] = "mars_15",
    [92] = "mars_16",
    [93] = "mars_17",
    [94] = "mars_10",
    [95] = "mars_1",
    [96] = "mars_3",
    [97] = "mars_4",
    [98] = "mars_2",
    [99] = "mars_6",
    [100] = "mars_5",
    [101] = "mars_12",
    [102] = "mars_7",
    [103] = "mars_8",
    [104] = "mars_11",
    [105] = "mars_9",
    [108] = "jupiter_0",
    [109] = "jupiter_13",
    [110] = "jupiter_14",
    [111] = "jupiter_15",
    [112] = "jupiter_16",
    [113] = "jupiter_17",
    [114] = "jupiter_7",
    [115] = "jupiter_1",
    [116] = "jupiter_3",
    [117] = "jupiter_2",
    [118] = "jupiter_4",
    [119] = "jupiter_5",
    [120] = "jupiter_12",
    [121] = "jupiter_9",
    [122] = "jupiter_11",
    [123] = "jupiter_10",
    [124] = "jupiter_8",
    [125] = "jupiter_6"
}

-- Starting with 0.3.0, the APWorld treats djinns as proper items.
-- Since we have to support the "gstla_djinn_held_*" key for a while to not break on older seeds,
-- we need some kind of compatibility layer that only counts these djinns once.
-- We can probably remove this layer a few months after 0.3.0 was released.
DJINN_AP_ID_START = 16384000
DJINN_FLAG_START = 48
DJINN_FLAGS_PER_ELEMENT = 20
DJINN_PER_ELEMENT = 18
DJINN_FLAG_BY_AP_ID = {}

for flag, _ in pairs(DJINN_MAPPING) do
    local offset = flag - DJINN_FLAG_START
    local element = offset // DJINN_FLAGS_PER_ELEMENT
    local djinndex = offset % DJINN_FLAGS_PER_ELEMENT
    local ap_id = DJINN_AP_ID_START + 2 * (element * DJINN_PER_ELEMENT + djinndex)
    DJINN_FLAG_BY_AP_ID[ap_id] = flag
end
