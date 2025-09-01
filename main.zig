const std = @import("std");


fn indice_alfabeto(i:u8) u8 {
    switch(i) {
        0  => return 'A',
        1  => return 'B',
        2  => return 'C',
        3  => return 'D',
        4  => return 'E',
        5  => return 'F',
        6  => return 'G',
        7  => return 'H',
        8  => return 'I',
        9  => return 'J',
        10 => return 'K',
        11 => return 'L',
        12 => return 'M',
        13 => return 'N',
        14 => return 'O',
        15 => return 'P',
        16 => return 'Q',
        17 => return 'R',
        18 => return 'S',
        19 => return 'T',
        20 => return 'U',
        21 => return 'V',
        22 => return 'W',
        23 => return 'X',
        24 => return 'Y',
        25 => return 'Z',
        26 => return 'a',
        27 => return 'b',
        28 => return 'c',
        29 => return 'd',
        30 => return 'e',
        31 => return 'f',
        32 => return 'g',
        33 => return 'h',
        34 => return 'i',
        35 => return 'j',
        36 => return 'k',
        37 => return 'l',
        38 => return 'm',
        39 => return 'n',
        40 => return 'o',
        41 => return 'p',
        42 => return 'q',
        43 => return 'r',
        44 => return 's',
        45 => return 't',
        46 => return 'u',
        47 => return 'v',
        48 => return 'w',
        49 => return 'x',
        50 => return 'y',
        51 => return 'z',
        52 => return '0',
        53 => return '1',
        54 => return '2',
        55 => return '3',
        56 => return '4',
        57 => return '5',
        58 => return '6',
        59 => return '7',
        60 => return '8',
        61 => return '9',
        62 => return '+',
        63 => return '/',
        else => @panic("minha lógica está errada"),
    }
}


fn encodeBase64(bytes: []const u8, allocator: std.heap.Allocator) ![]const u8 {

    if (bytes.len == 0) {
        return "";
    }



    var indices = try std.ArrayList(u24).initCapacity(allocator, bytes.len);
    defer indices.deinit(allocator);

    var proximo:*u24 = undefined;

    for(bytes, 0..) |byte, i| {
        switch(i % 3) {
            0 => {
                proximo = try indices.addOne(0);
                proximo.* = byte;
            },
            else => {
                proximo.* |= byte << (8 * i);
            },
        }
    }

    var string_codificada = try allocator.alloc(u8, indices.items.len * 4);
    var indice_string_codificada = 0;

    const primeiro_conjunto_de_seis_bits =  0b111111;
    const segundo_conjunto_de_seis_bits =  0b111111  <<  6;
    const terceiro_conjunto_de_seis_bits =  0b111111  << 12;
    const quarto_conjunto_de_seis_bits =    0b111111   << 18;

    for(indices) |indice| {
        string_codificada[indice_string_codificada] = indice_alfabeto((indice & primeiro_conjunto_de_seis_bits));
        indice_string_codificada += 1;
        string_codificada[indice_string_codificada] = indice_alfabeto((indice & segundo_conjunto_de_seis_bits) >> 6);
        indice_string_codificada += 1;
        string_codificada[indice_string_codificada] = indice_alfabeto((indice & terceiro_conjunto_de_seis_bits) >> 12);
        indice_string_codificada += 1;
        string_codificada[indice_string_codificada] = indice_alfabeto((indice & quarto_conjunto_de_seis_bits) >> 18);
        indice_string_codificada += 1;
    }

    return string_codificada;
}



pub fn main() void {


}
