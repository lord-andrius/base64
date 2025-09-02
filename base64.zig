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

fn alfabeto_byte(caractere: u8) u8 {
    switch(caractere) {
        'A' => return 0 ,
        'B' => return 1 ,
        'C' => return 2 ,
        'D' => return 3 ,
        'E' => return 4 ,
        'F' => return 5 ,
        'G' => return 6 ,
        'H' => return 7 ,
        'I' => return 8 ,
        'J' => return 9 ,
        'K' => return 10,
        'L' => return 11,
        'M' => return 12,
        'N' => return 13,
        'O' => return 14,
        'P' => return 15,
        'Q' => return 16,
        'R' => return 17,
        'S' => return 18,
        'T' => return 19,
        'U' => return 20,
        'V' => return 21,
        'W' => return 22,
        'X' => return 23,
        'Y' => return 24,
        'Z' => return 25,
        'a' => return 26,
        'b' => return 27,
        'c' => return 28,
        'd' => return 29,
        'e' => return 30,
        'f' => return 31,
        'g' => return 32,
        'h' => return 33,
        'i' => return 34,
        'j' => return 35,
        'k' => return 36,
        'l' => return 37,
        'm' => return 38,
        'n' => return 39,
        'o' => return 40,
        'p' => return 41,
        'q' => return 42,
        'r' => return 43,
        's' => return 44,
        't' => return 45,
        'u' => return 46,
        'v' => return 47,
        'w' => return 48,
        'x' => return 49,
        'y' => return 50,
        'z' => return 51,
        '0' => return 52,
        '1' => return 53,
        '2' => return 54,
        '3' => return 55,
        '4' => return 56,
        '5' => return 57,
        '6' => return 58,
        '7' => return 59,
        '8' => return 60,
        '9' => return 61,
        '+' => return 62,
        '/' => return 63,
        else => @panic("minha lógica está errada"),
    }
}


fn codificarBase64(bytes: []const u8, allocator: std.mem.Allocator) ![]const u8 {

    if (bytes.len == 0) {
        return "";
    }

    var indices = try std.ArrayList(u24).initCapacity(allocator, bytes.len);
    defer indices.deinit(allocator);

    var proximo:*u24 = undefined;

    for(bytes, 0..) |byte, i| {
        switch(i % 3) {
            0 => {
                proximo = try indices.addOne(allocator);
                proximo.* = @as(u24, byte) << 16;
            },
            1 => {
                proximo.* |= @as(u24, byte) << 8;
            },
            2 => {
                 proximo.* |= byte;
            },
            else => unreachable,
        }
    }

    var string_codificada = try allocator.alloc(u8, indices.items.len * 4);
    var indice_string_codificada:usize = 0;

    //const primeiro_conjunto_de_seis_bits:u24 =  0b111111 << 18;
    const segundo_conjunto_de_seis_bits:u24  =  0b111111 << 12;
    const terceiro_conjunto_de_seis_bits:u24 =  0b111111 <<  6;
    const quarto_conjunto_de_seis_bits:u24   =  0b111111;

    for(indices.items) |indice| {
        string_codificada[indice_string_codificada] = indice_alfabeto(@intCast(indice  >> 18));
        indice_string_codificada += 1;
        string_codificada[indice_string_codificada] = indice_alfabeto(@intCast((indice & segundo_conjunto_de_seis_bits) >> 12));
        indice_string_codificada += 1;
        if ((indice & terceiro_conjunto_de_seis_bits) >> 6 != 0) {
           string_codificada[indice_string_codificada] = indice_alfabeto(@intCast((indice &    terceiro_conjunto_de_seis_bits) >> 6));
        } else {
           string_codificada[indice_string_codificada] = '=';
        }
        indice_string_codificada += 1;
        if ((indice & quarto_conjunto_de_seis_bits) != 0) {
            string_codificada[indice_string_codificada] = indice_alfabeto(@intCast((indice & quarto_conjunto_de_seis_bits)));
        } else {
            string_codificada[indice_string_codificada] = '=';
        }
        indice_string_codificada += 1;
    }

    if (indice_string_codificada % 4 != 0) {
        string_codificada[indice_string_codificada] = '=';
    }

    return string_codificada;
}


//quem chama é que tem que liberar a memória.
fn decodificarBase64(string_codificada: []const u8, allocator: std.mem.Allocator) ![]u8 {
    try std.testing.expect(string_codificada.len % 4 == 0); // caso contrário a string é inválida
    // TODO: garantir que a string_codificada só contenha caractes do alfabeto

    var indices = try allocator.alloc(u24, string_codificada.len / 4);
    @memset(indices, 0);
    defer allocator.free(indices);

    for (string_codificada, 0..) |caractere, i| {
        if (caractere == '=') {
            break;
        }
        const byte:u24 = @intCast(alfabeto_byte(caractere));
        const indice_indices = i / 4;
        const modulo = i % 4;
        switch(modulo) {
            0 => indices[indice_indices] |= byte << 18,
            1 => indices[indice_indices] |= byte << 12,
            2 => indices[indice_indices] |= byte <<  6,
            3 => indices[indice_indices] |= byte,
            else => unreachable,
        }
    }

    //const segundo_conjunto_de_oito_bits:u24  =  0b11111111 << 16;
    //const terceiro_conjunto_de_oito_bits:u24 =  0b11111111 <<  8;


    var bytes_decodificados = try allocator.alloc(u8, string_codificada.len);
    var indice_bytes_decodificados:usize = 0;

    for (indices) |indice| {
        bytes_decodificados[indice_bytes_decodificados] = @intCast(indice >> 16);
        indice_bytes_decodificados += 1;
        bytes_decodificados[indice_bytes_decodificados] = @intCast((indice >> 8) & 0xff);
        indice_bytes_decodificados += 1;
        bytes_decodificados[indice_bytes_decodificados] = @intCast(indice & 0xff);
        indice_bytes_decodificados += 1;
    }

    var tamanho_bytes_decodificados: usize = indice_bytes_decodificados;
    const index_byte_zero = std.mem.indexOf(u8, bytes_decodificados, &[_]u8{0});
    if (index_byte_zero != null)
    {
        tamanho_bytes_decodificados = index_byte_zero.?;
    }

    bytes_decodificados = try allocator.realloc(bytes_decodificados, tamanho_bytes_decodificados);

    return bytes_decodificados;
}

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    const allocator = gpa.allocator();
    const word = "cabeça é o esquema!";
    const codificada = try codificarBase64(word, allocator);
    defer allocator.free(codificada);
    std.debug.print("{s}\n", .{codificada});
    const decodificada = try decodificarBase64(codificada, allocator);
    defer allocator.free(decodificada);
    std.debug.print("{s}\n", .{decodificada});


}
