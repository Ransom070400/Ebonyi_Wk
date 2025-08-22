module mad::ebonyi_sui_nft;

use std::string::String;
use sui::display;
use sui::package;

public struct EBONYI_SUI_NFT has drop {}

public struct EbonyiSuiNFT has key {
    id: UID,
    name: String,
    description: String,
}

fun init(otw: EBONYI_SUI_NFT, ctx: &mut TxContext) {
    let publisher = package::claim(otw, ctx);
    let mut display = display::new<EbonyiSuiNFT>(&publisher, ctx);
    display.add(
        b"image_url".to_string(),
        b"https://cocozqaswhyugfbilbxk.supabase.co/storage/v1/object/public/Codex-Lab/piger.jpg".to_string()
    );
    display.update_version();
    transfer::public_transfer(display, ctx.sender());
    transfer::public_transfer(publisher, ctx.sender());
}

public fun mint_to_address(
    name: String,
    addr: address,
    ctx: &mut TxContext,
) {
    let nft = EbonyiSuiNFT {
        id: object::new(ctx),
        name,
        description: b"Ebonyi Sui NFT Profile information".to_string()
    };
    transfer::transfer(nft, addr);
}
