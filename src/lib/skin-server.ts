import "server-only";
import { cookies } from "next/headers";
import { parseSkin, SKIN_COOKIE } from "@/lib/skin";

export const getSkin = async () => parseSkin((await cookies()).get(SKIN_COOKIE)?.value);
