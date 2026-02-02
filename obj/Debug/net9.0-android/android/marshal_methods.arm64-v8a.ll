; ModuleID = 'marshal_methods.arm64-v8a.ll'
source_filename = "marshal_methods.arm64-v8a.ll"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128"
target triple = "aarch64-unknown-linux-android21"

%struct.MarshalMethodName = type {
	i64, ; uint64_t id
	ptr ; char* name
}

%struct.MarshalMethodsManagedClass = type {
	i32, ; uint32_t token
	ptr ; MonoClass klass
}

@assembly_image_cache = dso_local local_unnamed_addr global [384 x ptr] zeroinitializer, align 8

; Each entry maps hash of an assembly name to an index into the `assembly_image_cache` array
@assembly_image_cache_hashes = dso_local local_unnamed_addr constant [1152 x i64] [
	i64 u0x001e58127c546039, ; 0: lib_System.Globalization.dll.so => 42
	i64 u0x0024d0f62dee05bd, ; 1: Xamarin.KotlinX.Coroutines.Core.dll => 315
	i64 u0x0071cf2d27b7d61e, ; 2: lib_Xamarin.AndroidX.SwipeRefreshLayout.dll.so => 293
	i64 u0x01109b0e4d99e61f, ; 3: System.ComponentModel.Annotations.dll => 13
	i64 u0x02123411c4e01926, ; 4: lib_Xamarin.AndroidX.Navigation.Runtime.dll.so => 283
	i64 u0x0284512fad379f7e, ; 5: System.Runtime.Handles => 105
	i64 u0x02a4c5a44384f885, ; 6: Microsoft.Extensions.Caching.Memory => 194
	i64 u0x02abedc11addc1ed, ; 7: lib_Mono.Android.Runtime.dll.so => 170
	i64 u0x02f55bf70672f5c8, ; 8: lib_System.IO.FileSystem.DriveInfo.dll.so => 48
	i64 u0x032267b2a94db371, ; 9: lib_Xamarin.AndroidX.AppCompat.dll.so => 239
	i64 u0x03621c804933a890, ; 10: System.Buffers => 7
	i64 u0x0363ac97a4cb84e6, ; 11: SQLitePCLRaw.provider.e_sqlite3.dll => 228
	i64 u0x0399610510a38a38, ; 12: lib_System.Private.DataContractSerialization.dll.so => 86
	i64 u0x043032f1d071fae0, ; 13: ru/Microsoft.Maui.Controls.resources => 373
	i64 u0x044440a55165631e, ; 14: lib-cs-Microsoft.Maui.Controls.resources.dll.so => 351
	i64 u0x046eb1581a80c6b0, ; 15: vi/Microsoft.Maui.Controls.resources => 379
	i64 u0x047408741db2431a, ; 16: Xamarin.AndroidX.DynamicAnimation => 259
	i64 u0x04e2310c90bf1f73, ; 17: lib-uk-Heron.MudCalendar.resources.dll.so => 347
	i64 u0x0517ef04e06e9f76, ; 18: System.Net.Primitives => 71
	i64 u0x0565d18c6da3de38, ; 19: Xamarin.AndroidX.RecyclerView => 286
	i64 u0x057bf9fa9fb09f7c, ; 20: Microsoft.Data.Sqlite.dll => 188
	i64 u0x0581db89237110e9, ; 21: lib_System.Collections.dll.so => 12
	i64 u0x05989cb940b225a9, ; 22: Microsoft.Maui.dll => 218
	i64 u0x05a1c25e78e22d87, ; 23: lib_System.Runtime.CompilerServices.Unsafe.dll.so => 102
	i64 u0x05ef98b6a1db882c, ; 24: lib_Microsoft.Data.Sqlite.dll.so => 188
	i64 u0x06076b5d2b581f08, ; 25: zh-HK/Microsoft.Maui.Controls.resources => 380
	i64 u0x06388ffe9f6c161a, ; 26: System.Xml.Linq.dll => 155
	i64 u0x06600c4c124cb358, ; 27: System.Configuration.dll => 19
	i64 u0x067f95c5ddab55b3, ; 28: lib_Xamarin.AndroidX.Fragment.Ktx.dll.so => 264
	i64 u0x0680a433c781bb3d, ; 29: Xamarin.AndroidX.Collection.Jvm => 246
	i64 u0x0690533f9fc14683, ; 30: lib_Microsoft.AspNetCore.Components.dll.so => 182
	i64 u0x069fff96ec92a91d, ; 31: System.Xml.XPath.dll => 160
	i64 u0x070b0847e18dab68, ; 32: Xamarin.AndroidX.Emoji2.ViewsHelper.dll => 261
	i64 u0x071daaf1b45a23ec, ; 33: lib_Blazorise.dll.so => 174
	i64 u0x0739448d84d3b016, ; 34: lib_Xamarin.AndroidX.VectorDrawable.dll.so => 296
	i64 u0x07469f2eecce9e85, ; 35: mscorlib.dll => 166
	i64 u0x07c57877c7ba78ad, ; 36: ru/Microsoft.Maui.Controls.resources.dll => 373
	i64 u0x07dcdc7460a0c5e4, ; 37: System.Collections.NonGeneric => 10
	i64 u0x08122e52765333c8, ; 38: lib_Microsoft.Extensions.Logging.Debug.dll.so => 212
	i64 u0x088610fc2509f69e, ; 39: lib_Xamarin.AndroidX.VectorDrawable.Animated.dll.so => 297
	i64 u0x08a7c865576bbde7, ; 40: System.Reflection.Primitives => 96
	i64 u0x08c9d051a4a817e5, ; 41: Xamarin.AndroidX.CustomView.PoolingContainer.dll => 257
	i64 u0x08f3c9788ee2153c, ; 42: Xamarin.AndroidX.DrawerLayout => 258
	i64 u0x09138715c92dba90, ; 43: lib_System.ComponentModel.Annotations.dll.so => 13
	i64 u0x0919c28b89381a0b, ; 44: lib_Microsoft.Extensions.Options.dll.so => 213
	i64 u0x092266563089ae3e, ; 45: lib_System.Collections.NonGeneric.dll.so => 10
	i64 u0x09d144a7e214d457, ; 46: System.Security.Cryptography => 127
	i64 u0x09e2b9f743db21a8, ; 47: lib_System.Reflection.Metadata.dll.so => 95
	i64 u0x0a805f95d98f597b, ; 48: lib_Microsoft.Extensions.Caching.Abstractions.dll.so => 193
	i64 u0x0abb3e2b271edc45, ; 49: System.Threading.Channels.dll => 139
	i64 u0x0b06b1feab070143, ; 50: System.Formats.Tar => 39
	i64 u0x0b3b632c3bbee20c, ; 51: sk/Microsoft.Maui.Controls.resources => 374
	i64 u0x0b6aff547b84fbe9, ; 52: Xamarin.KotlinX.Serialization.Core.Jvm => 318
	i64 u0x0b775e3b2f49ba6c, ; 53: lib-sv-Heron.MudCalendar.resources.dll.so => 345
	i64 u0x0b9044bde3413e80, ; 54: es/Heron.MudCalendar.resources.dll => 324
	i64 u0x0ba6063899031a9d, ; 55: Blazorise.Icons.FontAwesome => 176
	i64 u0x0be2e1f8ce4064ed, ; 56: Xamarin.AndroidX.ViewPager => 299
	i64 u0x0c3ca6cc978e2aae, ; 57: pt-BR/Microsoft.Maui.Controls.resources => 370
	i64 u0x0c59ad9fbbd43abe, ; 58: Mono.Android => 171
	i64 u0x0c65741e86371ee3, ; 59: lib_Xamarin.Android.Glide.GifDecoder.dll.so => 233
	i64 u0x0c74af560004e816, ; 60: Microsoft.Win32.Registry.dll => 5
	i64 u0x0c7790f60165fc06, ; 61: lib_Microsoft.Maui.Essentials.dll.so => 219
	i64 u0x0c83c82812e96127, ; 62: lib_System.Net.Mail.dll.so => 67
	i64 u0x0cce4bce83380b7f, ; 63: Xamarin.AndroidX.Security.SecurityCrypto => 290
	i64 u0x0d13cd7cce4284e4, ; 64: System.Security.SecureString => 130
	i64 u0x0d63f4f73521c24f, ; 65: lib_Xamarin.AndroidX.SavedState.SavedState.Ktx.dll.so => 289
	i64 u0x0e04e702012f8463, ; 66: Xamarin.AndroidX.Emoji2 => 260
	i64 u0x0e14e73a54dda68e, ; 67: lib_System.Net.NameResolution.dll.so => 68
	i64 u0x0f37dd7a62ae99af, ; 68: lib_Xamarin.AndroidX.Collection.Ktx.dll.so => 247
	i64 u0x0f5e7abaa7cf470a, ; 69: System.Net.HttpListener => 66
	i64 u0x1001f97bbe242e64, ; 70: System.IO.UnmanagedMemoryStream => 57
	i64 u0x102a31b45304b1da, ; 71: Xamarin.AndroidX.CustomView => 256
	i64 u0x1065c4cb554c3d75, ; 72: System.IO.IsolatedStorage.dll => 52
	i64 u0x10f6cfcbcf801616, ; 73: System.IO.Compression.Brotli => 43
	i64 u0x114443cdcf2091f1, ; 74: System.Security.Cryptography.Primitives => 125
	i64 u0x11a603952763e1d4, ; 75: System.Net.Mail => 67
	i64 u0x11a70d0e1009fb11, ; 76: System.Net.WebSockets.dll => 81
	i64 u0x11f26371eee0d3c1, ; 77: lib_Xamarin.AndroidX.Lifecycle.Runtime.Ktx.dll.so => 274
	i64 u0x12128b3f59302d47, ; 78: lib_System.Xml.Serialization.dll.so => 157
	i64 u0x123639456fb056da, ; 79: System.Reflection.Emit.Lightweight.dll => 92
	i64 u0x12521e9764603eaa, ; 80: lib_System.Resources.Reader.dll.so => 99
	i64 u0x125b7f94acb989db, ; 81: Xamarin.AndroidX.RecyclerView.dll => 286
	i64 u0x12d3b63863d4ab0b, ; 82: lib_System.Threading.Overlapped.dll.so => 140
	i64 u0x12e0c25637aeccf2, ; 83: da/Heron.MudCalendar.resources => 321
	i64 u0x134eab1061c395ee, ; 84: System.Transactions => 150
	i64 u0x138567fa954faa55, ; 85: Xamarin.AndroidX.Browser => 243
	i64 u0x13a01de0cbc3f06c, ; 86: lib-fr-Microsoft.Maui.Controls.resources.dll.so => 357
	i64 u0x13beedefb0e28a45, ; 87: lib_System.Xml.XmlDocument.dll.so => 161
	i64 u0x13f1e5e209e91af4, ; 88: lib_Java.Interop.dll.so => 168
	i64 u0x13f1e880c25d96d1, ; 89: he/Microsoft.Maui.Controls.resources => 358
	i64 u0x13fd5cd93094a4e2, ; 90: BCrypt.Net-Next => 173
	i64 u0x141371d7a28ec460, ; 91: Heron.MudCalendar.dll => 179
	i64 u0x143d8ea60a6a4011, ; 92: Microsoft.Extensions.DependencyInjection.Abstractions => 201
	i64 u0x1497051b917530bd, ; 93: lib_System.Net.WebSockets.dll.so => 81
	i64 u0x14d612a531c79c05, ; 94: Xamarin.JSpecify.dll => 310
	i64 u0x14e68447938213b7, ; 95: Xamarin.AndroidX.Collection.Ktx.dll => 247
	i64 u0x152a448bd1e745a7, ; 96: Microsoft.Win32.Primitives => 4
	i64 u0x1557de0138c445f4, ; 97: lib_Microsoft.Win32.Registry.dll.so => 5
	i64 u0x15bdc156ed462f2f, ; 98: lib_System.IO.FileSystem.dll.so => 51
	i64 u0x15e300c2c1668655, ; 99: System.Resources.Writer.dll => 101
	i64 u0x16054fdcb6b3098b, ; 100: Microsoft.Extensions.DependencyModel.dll => 202
	i64 u0x16274fa167780e50, ; 101: lib-nl-Heron.MudCalendar.resources.dll.so => 338
	i64 u0x16bf2a22df043a09, ; 102: System.IO.Pipes.dll => 56
	i64 u0x16ea2b318ad2d830, ; 103: System.Security.Cryptography.Algorithms => 120
	i64 u0x16eeae54c7ebcc08, ; 104: System.Reflection.dll => 98
	i64 u0x17125c9a85b4929f, ; 105: lib_netstandard.dll.so => 167
	i64 u0x1716866f7416792e, ; 106: lib_System.Security.AccessControl.dll.so => 118
	i64 u0x174f71c46216e44a, ; 107: Xamarin.KotlinX.Coroutines.Core => 315
	i64 u0x1752c12f1e1fc00c, ; 108: System.Core => 21
	i64 u0x17b56e25558a5d36, ; 109: lib-hu-Microsoft.Maui.Controls.resources.dll.so => 361
	i64 u0x17cd70889c8eb6c1, ; 110: lib-bg-Heron.MudCalendar.resources.dll.so => 319
	i64 u0x17f9358913beb16a, ; 111: System.Text.Encodings.Web => 137
	i64 u0x1809fb23f29ba44a, ; 112: lib_System.Reflection.TypeExtensions.dll.so => 97
	i64 u0x18402a709e357f3b, ; 113: lib_Xamarin.KotlinX.Serialization.Core.Jvm.dll.so => 318
	i64 u0x18a9befae51bb361, ; 114: System.Net.WebClient => 77
	i64 u0x18f0ce884e87d89a, ; 115: nb/Microsoft.Maui.Controls.resources.dll => 367
	i64 u0x1967a89f53340239, ; 116: PSC.Blazor.Components.Common => 222
	i64 u0x19777fba3c41b398, ; 117: Xamarin.AndroidX.Startup.StartupRuntime.dll => 292
	i64 u0x19a4c090f14ebb66, ; 118: System.Security.Claims => 119
	i64 u0x1a91866a319e9259, ; 119: lib_System.Collections.Concurrent.dll.so => 8
	i64 u0x1aac34d1917ba5d3, ; 120: lib_System.dll.so => 164
	i64 u0x1aad60783ffa3e5b, ; 121: lib-th-Microsoft.Maui.Controls.resources.dll.so => 376
	i64 u0x1aea8f1c3b282172, ; 122: lib_System.Net.Ping.dll.so => 70
	i64 u0x1b4b7a1d0d265fa2, ; 123: Xamarin.Android.Glide.DiskLruCache => 232
	i64 u0x1b8700ce6e547c0b, ; 124: lib_Microsoft.AspNetCore.Components.Forms.dll.so => 183
	i64 u0x1bbdb16cfa73e785, ; 125: Xamarin.AndroidX.Lifecycle.Runtime.Ktx.Android => 275
	i64 u0x1bc766e07b2b4241, ; 126: Xamarin.AndroidX.ResourceInspection.Annotation.dll => 287
	i64 u0x1c5217a9e4973753, ; 127: lib_Microsoft.Extensions.FileProviders.Physical.dll.so => 206
	i64 u0x1c753b5ff15bce1b, ; 128: Mono.Android.Runtime.dll => 170
	i64 u0x1cd47467799d8250, ; 129: System.Threading.Tasks.dll => 144
	i64 u0x1d23eafdc6dc346c, ; 130: System.Globalization.Calendars.dll => 40
	i64 u0x1da4110562816681, ; 131: Xamarin.AndroidX.Security.SecurityCrypto.dll => 290
	i64 u0x1db6820994506bf5, ; 132: System.IO.FileSystem.AccessControl.dll => 47
	i64 u0x1dbb0c2c6a999acb, ; 133: System.Diagnostics.StackTrace => 30
	i64 u0x1e1f764048d70d22, ; 134: ru/Heron.MudCalendar.resources => 342
	i64 u0x1e3d87657e9659bc, ; 135: Xamarin.AndroidX.Navigation.UI => 284
	i64 u0x1e71143913d56c10, ; 136: lib-ko-Microsoft.Maui.Controls.resources.dll.so => 365
	i64 u0x1e7c31185e2fb266, ; 137: lib_System.Threading.Tasks.Parallel.dll.so => 143
	i64 u0x1ed8fcce5e9b50a0, ; 138: Microsoft.Extensions.Options.dll => 213
	i64 u0x1f055d15d807e1b2, ; 139: System.Xml.XmlSerializer => 162
	i64 u0x1f1ed22c1085f044, ; 140: lib_System.Diagnostics.FileVersionInfo.dll.so => 28
	i64 u0x1f61df9c5b94d2c1, ; 141: lib_System.Numerics.dll.so => 84
	i64 u0x1f750bb5421397de, ; 142: lib_Xamarin.AndroidX.Tracing.Tracing.dll.so => 294
	i64 u0x20237ea48006d7a8, ; 143: lib_System.Net.WebClient.dll.so => 77
	i64 u0x209375905fcc1bad, ; 144: lib_System.IO.Compression.Brotli.dll.so => 43
	i64 u0x20fab3cf2dfbc8df, ; 145: lib_System.Diagnostics.Process.dll.so => 29
	i64 u0x2110167c128cba15, ; 146: System.Globalization => 42
	i64 u0x21419508838f7547, ; 147: System.Runtime.CompilerServices.VisualC => 103
	i64 u0x2174319c0d835bc9, ; 148: System.Runtime => 117
	i64 u0x2198e5bc8b7153fa, ; 149: Xamarin.AndroidX.Annotation.Experimental.dll => 237
	i64 u0x219ea1b751a4dee4, ; 150: lib_System.IO.Compression.ZipFile.dll.so => 45
	i64 u0x21cc7e445dcd5469, ; 151: System.Reflection.Emit.ILGeneration => 91
	i64 u0x220fd4f2e7c48170, ; 152: th/Microsoft.Maui.Controls.resources => 376
	i64 u0x224538d85ed15a82, ; 153: System.IO.Pipes => 56
	i64 u0x22908438c6bed1af, ; 154: lib_System.Threading.Timer.dll.so => 147
	i64 u0x237be844f1f812c7, ; 155: System.Threading.Thread.dll => 145
	i64 u0x23807c59646ec4f3, ; 156: lib_Microsoft.EntityFrameworkCore.dll.so => 189
	i64 u0x23852b3bdc9f7096, ; 157: System.Resources.ResourceManager => 100
	i64 u0x23986dd7e5d4fc01, ; 158: System.IO.FileSystem.Primitives.dll => 49
	i64 u0x23baf30eaf013084, ; 159: id/Heron.MudCalendar.resources => 331
	i64 u0x2407aef2bbe8fadf, ; 160: System.Console => 20
	i64 u0x240abe014b27e7d3, ; 161: Xamarin.AndroidX.Core.dll => 252
	i64 u0x24612c62b00e3316, ; 162: lib_PSC.Blazor.Components.Common.dll.so => 222
	i64 u0x247619fe4413f8bf, ; 163: System.Runtime.Serialization.Primitives.dll => 114
	i64 u0x24d2b2afbff26a03, ; 164: Blazorise => 174
	i64 u0x24de8d301281575e, ; 165: Xamarin.Android.Glide => 230
	i64 u0x252073cc3caa62c2, ; 166: fr/Microsoft.Maui.Controls.resources.dll => 357
	i64 u0x256b8d41255f01b1, ; 167: Xamarin.Google.Crypto.Tink.Android => 305
	i64 u0x25a0a7eff76ea08e, ; 168: SQLitePCLRaw.batteries_v2.dll => 225
	i64 u0x263f1309dfd3febb, ; 169: lib-zh-Heron.MudCalendar.resources.dll.so => 348
	i64 u0x2662c629b96b0b30, ; 170: lib_Xamarin.Kotlin.StdLib.dll.so => 311
	i64 u0x268c1439f13bcc29, ; 171: lib_Microsoft.Extensions.Primitives.dll.so => 214
	i64 u0x26a670e154a9c54b, ; 172: System.Reflection.Extensions.dll => 94
	i64 u0x26d077d9678fe34f, ; 173: System.IO.dll => 58
	i64 u0x273f3515de5faf0d, ; 174: id/Microsoft.Maui.Controls.resources.dll => 362
	i64 u0x2742545f9094896d, ; 175: hr/Microsoft.Maui.Controls.resources => 360
	i64 u0x2759af78ab94d39b, ; 176: System.Net.WebSockets => 81
	i64 u0x27b2b16f3e9de038, ; 177: Xamarin.Google.Crypto.Tink.Android.dll => 305
	i64 u0x27b410442fad6cf1, ; 178: Java.Interop.dll => 168
	i64 u0x27b97e0d52c3034a, ; 179: System.Diagnostics.Debug => 26
	i64 u0x27d02a8c78fe0900, ; 180: QuestPDF.dll => 224
	i64 u0x2801845a2c71fbfb, ; 181: System.Net.Primitives.dll => 71
	i64 u0x286835e259162700, ; 182: lib_Xamarin.AndroidX.ProfileInstaller.ProfileInstaller.dll.so => 285
	i64 u0x28e92dbf9c8bafc0, ; 183: Heron.MudCalendar => 179
	i64 u0x2949f3617a02c6b2, ; 184: Xamarin.AndroidX.ExifInterface => 262
	i64 u0x2a128783efe70ba0, ; 185: uk/Microsoft.Maui.Controls.resources.dll => 378
	i64 u0x2a3b095612184159, ; 186: lib_System.Net.NetworkInformation.dll.so => 69
	i64 u0x2a6507a5ffabdf28, ; 187: System.Diagnostics.TraceSource.dll => 33
	i64 u0x2a7778be2137b0f4, ; 188: et/Heron.MudCalendar.resources.dll => 325
	i64 u0x2a8110e9c10d5f52, ; 189: MyDailyJournal => 0
	i64 u0x2acef5c76f06383d, ; 190: lib-ru-Heron.MudCalendar.resources.dll.so => 342
	i64 u0x2ad156c8e1354139, ; 191: fi/Microsoft.Maui.Controls.resources => 356
	i64 u0x2ad5d6b13b7a3e04, ; 192: System.ComponentModel.DataAnnotations.dll => 14
	i64 u0x2af298f63581d886, ; 193: System.Text.RegularExpressions.dll => 138
	i64 u0x2afc1c4f898552ee, ; 194: lib_System.Formats.Asn1.dll.so => 38
	i64 u0x2b148910ed40fbf9, ; 195: zh-Hant/Microsoft.Maui.Controls.resources.dll => 382
	i64 u0x2b4d4904cebfa4e9, ; 196: Microsoft.Extensions.FileSystemGlobbing => 207
	i64 u0x2b6989d78cba9a15, ; 197: Xamarin.AndroidX.Concurrent.Futures.dll => 248
	i64 u0x2bc1a61daabe94cf, ; 198: ro/Heron.MudCalendar.resources => 341
	i64 u0x2c8bd14bb93a7d82, ; 199: lib-pl-Microsoft.Maui.Controls.resources.dll.so => 369
	i64 u0x2cbd9262ca785540, ; 200: lib_System.Text.Encoding.CodePages.dll.so => 134
	i64 u0x2cc9e1fed6257257, ; 201: lib_System.Reflection.Emit.Lightweight.dll.so => 92
	i64 u0x2cd723e9fe623c7c, ; 202: lib_System.Private.Xml.Linq.dll.so => 88
	i64 u0x2d169d318a968379, ; 203: System.Threading.dll => 148
	i64 u0x2d47774b7d993f59, ; 204: sv/Microsoft.Maui.Controls.resources.dll => 375
	i64 u0x2d5ffcae1ad0aaca, ; 205: System.Data.dll => 24
	i64 u0x2db915caf23548d2, ; 206: System.Text.Json.dll => 229
	i64 u0x2dcaa0bb15a4117a, ; 207: System.IO.UnmanagedMemoryStream.dll => 57
	i64 u0x2e5a40c319acb800, ; 208: System.IO.FileSystem => 51
	i64 u0x2e6f1f226821322a, ; 209: el/Microsoft.Maui.Controls.resources.dll => 354
	i64 u0x2e8ff3fae87a8245, ; 210: lib_Microsoft.JSInterop.dll.so => 215
	i64 u0x2f02f94df3200fe5, ; 211: System.Diagnostics.Process => 29
	i64 u0x2f2e98e1c89b1aff, ; 212: System.Xml.ReaderWriter => 156
	i64 u0x2f31b359efccbea1, ; 213: lib_Blazorise.Licensing.dll.so => 177
	i64 u0x2f5911d9ba814e4e, ; 214: System.Diagnostics.Tracing => 34
	i64 u0x2f84070a459bc31f, ; 215: lib_System.Xml.dll.so => 163
	i64 u0x2feb4d2fcda05cfd, ; 216: Microsoft.Extensions.Caching.Abstractions.dll => 193
	i64 u0x309ee9eeec09a71e, ; 217: lib_Xamarin.AndroidX.Fragment.dll.so => 263
	i64 u0x30c6dda129408828, ; 218: System.IO.IsolatedStorage => 52
	i64 u0x310d9651ec86c411, ; 219: Microsoft.Extensions.FileProviders.Embedded => 205
	i64 u0x31195fef5d8fb552, ; 220: _Microsoft.Android.Resource.Designer.dll => 383
	i64 u0x312c8ed623cbfc8d, ; 221: Xamarin.AndroidX.Window.dll => 301
	i64 u0x31496b779ed0663d, ; 222: lib_System.Reflection.DispatchProxy.dll.so => 90
	i64 u0x315f08d19390dc36, ; 223: Xamarin.Google.ErrorProne.TypeAnnotations => 307
	i64 u0x32243413e774362a, ; 224: Xamarin.AndroidX.CardView.dll => 244
	i64 u0x3235427f8d12dae1, ; 225: lib_System.Drawing.Primitives.dll.so => 35
	i64 u0x329753a17a517811, ; 226: fr/Microsoft.Maui.Controls.resources => 357
	i64 u0x32aa989ff07a84ff, ; 227: lib_System.Xml.ReaderWriter.dll.so => 156
	i64 u0x32cffee546b8fe0e, ; 228: lib-sl-Heron.MudCalendar.resources.dll.so => 344
	i64 u0x33642d5508314e46, ; 229: Microsoft.Extensions.FileSystemGlobbing.dll => 207
	i64 u0x33829542f112d59b, ; 230: System.Collections.Immutable => 9
	i64 u0x33a31443733849fe, ; 231: lib-es-Microsoft.Maui.Controls.resources.dll.so => 355
	i64 u0x33fcead26f6850cb, ; 232: Blazorise.Licensing.dll => 177
	i64 u0x341abc357fbb4ebf, ; 233: lib_System.Net.Sockets.dll.so => 76
	i64 u0x3496c1e2dcaf5ecc, ; 234: lib_System.IO.Pipes.AccessControl.dll.so => 55
	i64 u0x34bd01fd4be06ee3, ; 235: lib_Microsoft.Extensions.FileProviders.Composite.dll.so => 204
	i64 u0x34dfd74fe2afcf37, ; 236: Microsoft.Maui => 218
	i64 u0x34e292762d9615df, ; 237: cs/Microsoft.Maui.Controls.resources.dll => 351
	i64 u0x3508234247f48404, ; 238: Microsoft.Maui.Controls => 216
	i64 u0x353590da528c9d22, ; 239: System.ComponentModel.Annotations => 13
	i64 u0x3549870798b4cd30, ; 240: lib_Xamarin.AndroidX.ViewPager2.dll.so => 300
	i64 u0x355282fc1c909694, ; 241: Microsoft.Extensions.Configuration => 195
	i64 u0x3552fc5d578f0fbf, ; 242: Xamarin.AndroidX.Arch.Core.Common => 241
	i64 u0x355c649948d55d97, ; 243: lib_System.Runtime.Intrinsics.dll.so => 109
	i64 u0x35ea9d1c6834bc8c, ; 244: Xamarin.AndroidX.Lifecycle.ViewModel.Ktx.dll => 278
	i64 u0x36196eb8124a6610, ; 245: fr/Heron.MudCalendar.resources => 328
	i64 u0x3628ab68db23a01a, ; 246: lib_System.Diagnostics.Tools.dll.so => 32
	i64 u0x365e73a7eebdeec4, ; 247: uk/Heron.MudCalendar.resources.dll => 347
	i64 u0x3673b042508f5b6b, ; 248: lib_System.Runtime.Extensions.dll.so => 104
	i64 u0x36740f1a8ecdc6c4, ; 249: System.Numerics => 84
	i64 u0x36b0c94336720df9, ; 250: fa/Heron.MudCalendar.resources.dll => 326
	i64 u0x36b2b50fdf589ae2, ; 251: System.Reflection.Emit.Lightweight => 92
	i64 u0x36cada77dc79928b, ; 252: System.IO.MemoryMappedFiles => 53
	i64 u0x374ef46b06791af6, ; 253: System.Reflection.Primitives.dll => 96
	i64 u0x376bf93e521a5417, ; 254: lib_Xamarin.Jetbrains.Annotations.dll.so => 309
	i64 u0x37bc29f3183003b6, ; 255: lib_System.IO.dll.so => 58
	i64 u0x380134e03b1e160a, ; 256: System.Collections.Immutable.dll => 9
	i64 u0x38049b5c59b39324, ; 257: System.Runtime.CompilerServices.Unsafe => 102
	i64 u0x385c17636bb6fe6e, ; 258: Xamarin.AndroidX.CustomView.dll => 256
	i64 u0x38869c811d74050e, ; 259: System.Net.NameResolution.dll => 68
	i64 u0x393c226616977fdb, ; 260: lib_Xamarin.AndroidX.ViewPager.dll.so => 299
	i64 u0x395e37c3334cf82a, ; 261: lib-ca-Microsoft.Maui.Controls.resources.dll.so => 350
	i64 u0x39ac3117268ff367, ; 262: it/Heron.MudCalendar.resources.dll => 332
	i64 u0x39c3107c28752af1, ; 263: lib_Microsoft.Extensions.FileProviders.Abstractions.dll.so => 203
	i64 u0x3ab5859054645f72, ; 264: System.Security.Cryptography.Primitives.dll => 125
	i64 u0x3ad75090c3fac0e9, ; 265: lib_Xamarin.AndroidX.ResourceInspection.Annotation.dll.so => 287
	i64 u0x3ae44ac43a1fbdbb, ; 266: System.Runtime.Serialization => 116
	i64 u0x3b35644dfbd41624, ; 267: el/Heron.MudCalendar.resources.dll => 323
	i64 u0x3b860f9932505633, ; 268: lib_System.Text.Encoding.Extensions.dll.so => 135
	i64 u0x3b9c199f0dd23332, ; 269: lib-hr-Heron.MudCalendar.resources.dll.so => 329
	i64 u0x3be6248c2bc7dc8c, ; 270: Microsoft.JSInterop.dll => 215
	i64 u0x3c3aafb6b3a00bf6, ; 271: lib_System.Security.Cryptography.X509Certificates.dll.so => 126
	i64 u0x3c4049146b59aa90, ; 272: System.Runtime.InteropServices.JavaScript => 106
	i64 u0x3c7c495f58ac5ee9, ; 273: Xamarin.Kotlin.StdLib => 311
	i64 u0x3c7e5ed3d5db71bb, ; 274: System.Security => 131
	i64 u0x3cd9d281d402eb9b, ; 275: Xamarin.AndroidX.Browser.dll => 243
	i64 u0x3d1c50cc001a991e, ; 276: Xamarin.Google.Guava.ListenableFuture.dll => 308
	i64 u0x3d2b1913edfc08d7, ; 277: lib_System.Threading.ThreadPool.dll.so => 146
	i64 u0x3d46f0b995082740, ; 278: System.Xml.Linq => 155
	i64 u0x3d8a8f400514a790, ; 279: Xamarin.AndroidX.Fragment.Ktx.dll => 264
	i64 u0x3d959ed7f652ae46, ; 280: PSC.Blazor.Components.Common.dll => 222
	i64 u0x3d9c2a242b040a50, ; 281: lib_Xamarin.AndroidX.Core.dll.so => 252
	i64 u0x3da7781d6333a8fe, ; 282: SQLitePCLRaw.batteries_v2 => 225
	i64 u0x3db495de2204755c, ; 283: Microsoft.Extensions.Configuration.FileExtensions => 198
	i64 u0x3dbb6b9f5ab90fa7, ; 284: lib_Xamarin.AndroidX.DynamicAnimation.dll.so => 259
	i64 u0x3e5441657549b213, ; 285: Xamarin.AndroidX.ResourceInspection.Annotation => 287
	i64 u0x3e57d4d195c53c2e, ; 286: System.Reflection.TypeExtensions => 97
	i64 u0x3e616ab4ed1f3f15, ; 287: lib_System.Data.dll.so => 24
	i64 u0x3e7f8912b96e5065, ; 288: Microsoft.AspNetCore.Components.WebView.dll => 185
	i64 u0x3f1d226e6e06db7e, ; 289: Xamarin.AndroidX.SlidingPaneLayout.dll => 291
	i64 u0x3f510adf788828dd, ; 290: System.Threading.Tasks.Extensions => 142
	i64 u0x400eb4a58d8d746b, ; 291: lib_QuestPDF.dll.so => 224
	i64 u0x407a10bb4bf95829, ; 292: lib_Xamarin.AndroidX.Navigation.Common.dll.so => 281
	i64 u0x40c98b6bd77346d4, ; 293: Microsoft.VisualBasic.dll => 3
	i64 u0x41339604fd7eb0fb, ; 294: ko/Heron.MudCalendar.resources => 334
	i64 u0x41833cf766d27d96, ; 295: mscorlib => 166
	i64 u0x41cab042be111c34, ; 296: lib_Xamarin.AndroidX.AppCompat.AppCompatResources.dll.so => 240
	i64 u0x41f93add55d80a27, ; 297: lib_Microsoft.Extensions.Localization.dll.so => 208
	i64 u0x423a9ecc4d905a88, ; 298: lib_System.Resources.ResourceManager.dll.so => 100
	i64 u0x423bf51ae7def810, ; 299: System.Xml.XPath => 160
	i64 u0x42462ff15ddba223, ; 300: System.Resources.Reader.dll => 99
	i64 u0x4291015ff4e5ef71, ; 301: Xamarin.AndroidX.Core.ViewTree.dll => 254
	i64 u0x42a31b86e6ccc3f0, ; 302: System.Diagnostics.Contracts => 25
	i64 u0x42c12e8c1a5318eb, ; 303: PSC.Blazor.Components.MarkdownEditor.dll => 223
	i64 u0x430e95b891249788, ; 304: lib_System.Reflection.Emit.dll.so => 93
	i64 u0x43375950ec7c1b6a, ; 305: netstandard.dll => 167
	i64 u0x434c4e1d9284cdae, ; 306: Mono.Android.dll => 171
	i64 u0x43505013578652a0, ; 307: lib_Xamarin.AndroidX.Activity.Ktx.dll.so => 235
	i64 u0x437d06c381ed575a, ; 308: lib_Microsoft.VisualBasic.dll.so => 3
	i64 u0x43950f84de7cc79a, ; 309: pl/Microsoft.Maui.Controls.resources.dll => 369
	i64 u0x43e8ca5bc927ff37, ; 310: lib_Xamarin.AndroidX.Emoji2.ViewsHelper.dll.so => 261
	i64 u0x448bd33429269b19, ; 311: Microsoft.CSharp => 1
	i64 u0x4499fa3c8e494654, ; 312: lib_System.Runtime.Serialization.Primitives.dll.so => 114
	i64 u0x4515080865a951a5, ; 313: Xamarin.Kotlin.StdLib.dll => 311
	i64 u0x453c1277f85cf368, ; 314: lib_Microsoft.EntityFrameworkCore.Abstractions.dll.so => 190
	i64 u0x4545802489b736b9, ; 315: Xamarin.AndroidX.Fragment.Ktx => 264
	i64 u0x454b4d1e66bb783c, ; 316: Xamarin.AndroidX.Lifecycle.Process => 271
	i64 u0x456308e59c82d62f, ; 317: it/Heron.MudCalendar.resources => 332
	i64 u0x45c40276a42e283e, ; 318: System.Diagnostics.TraceSource => 33
	i64 u0x45d443f2a29adc37, ; 319: System.AppContext.dll => 6
	i64 u0x45fcc9fd66f25095, ; 320: Microsoft.Extensions.DependencyModel => 202
	i64 u0x460bea576119543a, ; 321: Blazorise.Bootstrap5 => 175
	i64 u0x46a4213bc97fe5ae, ; 322: lib-ru-Microsoft.Maui.Controls.resources.dll.so => 373
	i64 u0x47358bd471172e1d, ; 323: lib_System.Xml.Linq.dll.so => 155
	i64 u0x476b9c2e9e64307b, ; 324: zh/Heron.MudCalendar.resources => 348
	i64 u0x47daf4e1afbada10, ; 325: pt/Microsoft.Maui.Controls.resources => 371
	i64 u0x480c0a47dd42dd81, ; 326: lib_System.IO.MemoryMappedFiles.dll.so => 53
	i64 u0x49e952f19a4e2022, ; 327: System.ObjectModel => 85
	i64 u0x49f61f655a6a21de, ; 328: Microsoft.Extensions.Localization.Abstractions.dll => 209
	i64 u0x49f9e6948a8131e4, ; 329: lib_Xamarin.AndroidX.VersionedParcelable.dll.so => 298
	i64 u0x4a5667b2462a664b, ; 330: lib_Xamarin.AndroidX.Navigation.UI.dll.so => 284
	i64 u0x4a7a18981dbd56bc, ; 331: System.IO.Compression.FileSystem.dll => 44
	i64 u0x4aa5c60350917c06, ; 332: lib_Xamarin.AndroidX.Lifecycle.LiveData.Core.Ktx.dll.so => 270
	i64 u0x4b07a0ed0ab33ff4, ; 333: System.Runtime.Extensions.dll => 104
	i64 u0x4b576d47ac054f3c, ; 334: System.IO.FileSystem.AccessControl => 47
	i64 u0x4b785717646655f8, ; 335: nb/Heron.MudCalendar.resources.dll => 337
	i64 u0x4b7b6532ded934b7, ; 336: System.Text.Json => 229
	i64 u0x4c45f0000b8fcbb6, ; 337: sk/Heron.MudCalendar.resources => 343
	i64 u0x4c7755cf07ad2d5f, ; 338: System.Net.Http.Json.dll => 64
	i64 u0x4c94512fdc37db33, ; 339: lib-tr-Heron.MudCalendar.resources.dll.so => 346
	i64 u0x4ca014ceac582c86, ; 340: Microsoft.EntityFrameworkCore.Relational.dll => 191
	i64 u0x4cc5f15266470798, ; 341: lib_Xamarin.AndroidX.Loader.dll.so => 280
	i64 u0x4cf6f67dc77aacd2, ; 342: System.Net.NetworkInformation.dll => 69
	i64 u0x4d09b927c2d8c67c, ; 343: Markdig.dll => 180
	i64 u0x4d1389a3fcf75d53, ; 344: id/Heron.MudCalendar.resources.dll => 331
	i64 u0x4d3183dd245425d4, ; 345: System.Net.WebSockets.Client.dll => 80
	i64 u0x4d479f968a05e504, ; 346: System.Linq.Expressions.dll => 59
	i64 u0x4d55a010ffc4faff, ; 347: System.Private.Xml => 89
	i64 u0x4d5cbe77561c5b2e, ; 348: System.Web.dll => 153
	i64 u0x4d77512dbd86ee4c, ; 349: lib_Xamarin.AndroidX.Arch.Core.Common.dll.so => 241
	i64 u0x4d7793536e79c309, ; 350: System.ServiceProcess => 133
	i64 u0x4d95fccc1f67c7ca, ; 351: System.Runtime.Loader.dll => 110
	i64 u0x4dcf44c3c9b076a2, ; 352: it/Microsoft.Maui.Controls.resources.dll => 363
	i64 u0x4dd9247f1d2c3235, ; 353: Xamarin.AndroidX.Loader.dll => 280
	i64 u0x4df510084e2a0bae, ; 354: Microsoft.JSInterop => 215
	i64 u0x4e2aeee78e2c4a87, ; 355: Xamarin.AndroidX.ProfileInstaller.ProfileInstaller => 285
	i64 u0x4e32f00cb0937401, ; 356: Mono.Android.Runtime => 170
	i64 u0x4e5eea4668ac2b18, ; 357: System.Text.Encoding.CodePages => 134
	i64 u0x4e9b5ad306771983, ; 358: zh/Heron.MudCalendar.resources.dll => 348
	i64 u0x4ebd0c4b82c5eefc, ; 359: lib_System.Threading.Channels.dll.so => 139
	i64 u0x4ee8eaa9c9c1151a, ; 360: System.Globalization.Calendars => 40
	i64 u0x4f21ee6ef9eb527e, ; 361: ca/Microsoft.Maui.Controls.resources => 350
	i64 u0x4fd5f3ee53d0a4f0, ; 362: SQLitePCLRaw.lib.e_sqlite3.android => 227
	i64 u0x4fdc964ec1888e25, ; 363: lib_Microsoft.Extensions.Configuration.Binder.dll.so => 197
	i64 u0x5037f0be3c28c7a3, ; 364: lib_Microsoft.Maui.Controls.dll.so => 216
	i64 u0x50c3a29b21050d45, ; 365: System.Linq.Parallel.dll => 60
	i64 u0x5116b21580ae6eb0, ; 366: Microsoft.Extensions.Configuration.Binder.dll => 197
	i64 u0x5131bbe80989093f, ; 367: Xamarin.AndroidX.Lifecycle.ViewModel.Android.dll => 277
	i64 u0x516324a5050a7e3c, ; 368: System.Net.WebProxy => 79
	i64 u0x516d6f0b21a303de, ; 369: lib_System.Diagnostics.Contracts.dll.so => 25
	i64 u0x51bb8a2afe774e32, ; 370: System.Drawing => 36
	i64 u0x5221b847b45bd780, ; 371: tr/Heron.MudCalendar.resources.dll => 346
	i64 u0x5247c5c32a4140f0, ; 372: System.Resources.Reader => 99
	i64 u0x526bb15e3c386364, ; 373: Xamarin.AndroidX.Lifecycle.Runtime.Ktx.dll => 274
	i64 u0x526ce79eb8e90527, ; 374: lib_System.Net.Primitives.dll.so => 71
	i64 u0x52829f00b4467c38, ; 375: lib_System.Data.Common.dll.so => 22
	i64 u0x529ffe06f39ab8db, ; 376: Xamarin.AndroidX.Core => 252
	i64 u0x52ff996554dbf352, ; 377: Microsoft.Maui.Graphics => 220
	i64 u0x530b276daff7ee7a, ; 378: lib-hu-Heron.MudCalendar.resources.dll.so => 330
	i64 u0x535f7e40e8fef8af, ; 379: lib-sk-Microsoft.Maui.Controls.resources.dll.so => 374
	i64 u0x53978aac584c666e, ; 380: lib_System.Security.Cryptography.Cng.dll.so => 121
	i64 u0x53a96d5c86c9e194, ; 381: System.Net.NetworkInformation => 69
	i64 u0x53be1038a61e8d44, ; 382: System.Runtime.InteropServices.RuntimeInformation.dll => 107
	i64 u0x53c3014b9437e684, ; 383: lib-zh-HK-Microsoft.Maui.Controls.resources.dll.so => 380
	i64 u0x5435e6f049e9bc37, ; 384: System.Security.Claims.dll => 119
	i64 u0x54795225dd1587af, ; 385: lib_System.Runtime.dll.so => 117
	i64 u0x547a34f14e5f6210, ; 386: Xamarin.AndroidX.Lifecycle.Common.dll => 266
	i64 u0x54be654835e2719f, ; 387: lib-lt-Heron.MudCalendar.resources.dll.so => 335
	i64 u0x556e8b63b660ab8b, ; 388: Xamarin.AndroidX.Lifecycle.Common.Jvm.dll => 267
	i64 u0x5588627c9a108ec9, ; 389: System.Collections.Specialized => 11
	i64 u0x55a898e4f42e3fae, ; 390: Microsoft.VisualBasic.Core.dll => 2
	i64 u0x55fa0c610fe93bb1, ; 391: lib_System.Security.Cryptography.OpenSsl.dll.so => 124
	i64 u0x56442b99bc64bb47, ; 392: System.Runtime.Serialization.Xml.dll => 115
	i64 u0x56a8b26e1aeae27b, ; 393: System.Threading.Tasks.Dataflow => 141
	i64 u0x56f932d61e93c07f, ; 394: System.Globalization.Extensions => 41
	i64 u0x57100d2f2e14b56d, ; 395: MudBlazor => 221
	i64 u0x571c5cfbec5ae8e2, ; 396: System.Private.Uri => 87
	i64 u0x576499c9f52fea31, ; 397: Xamarin.AndroidX.Annotation => 236
	i64 u0x578cd35c91d7b347, ; 398: lib_SQLitePCLRaw.core.dll.so => 226
	i64 u0x579a06fed6eec900, ; 399: System.Private.CoreLib.dll => 172
	i64 u0x57c542c14049b66d, ; 400: System.Diagnostics.DiagnosticSource => 27
	i64 u0x581a8bd5cfda563e, ; 401: System.Threading.Timer => 147
	i64 u0x584ac38e21d2fde1, ; 402: Microsoft.Extensions.Configuration.Binder => 197
	i64 u0x58601b2dda4a27b9, ; 403: lib-ja-Microsoft.Maui.Controls.resources.dll.so => 364
	i64 u0x58688d9af496b168, ; 404: Microsoft.Extensions.DependencyInjection.dll => 200
	i64 u0x588c167a79db6bfb, ; 405: lib_Xamarin.Google.ErrorProne.Annotations.dll.so => 306
	i64 u0x5906028ae5151104, ; 406: Xamarin.AndroidX.Activity.Ktx => 235
	i64 u0x595a356d23e8da9a, ; 407: lib_Microsoft.CSharp.dll.so => 1
	i64 u0x59f9e60b9475085f, ; 408: lib_Xamarin.AndroidX.Annotation.Experimental.dll.so => 237
	i64 u0x5a329d08bfd560e8, ; 409: bg/Heron.MudCalendar.resources => 319
	i64 u0x5a745f5101a75527, ; 410: lib_System.IO.Compression.FileSystem.dll.so => 44
	i64 u0x5a89a886ae30258d, ; 411: lib_Xamarin.AndroidX.CoordinatorLayout.dll.so => 251
	i64 u0x5a8f6699f4a1caa9, ; 412: lib_System.Threading.dll.so => 148
	i64 u0x5a8fc1e46e38eece, ; 413: lib-pl-Heron.MudCalendar.resources.dll.so => 339
	i64 u0x5ae9cd33b15841bf, ; 414: System.ComponentModel => 18
	i64 u0x5b54391bdc6fcfe6, ; 415: System.Private.DataContractSerialization => 86
	i64 u0x5b5f0e240a06a2a2, ; 416: da/Microsoft.Maui.Controls.resources.dll => 352
	i64 u0x5b8109e8e14c5e3e, ; 417: System.Globalization.Extensions.dll => 41
	i64 u0x5bddd04d72a9e350, ; 418: Xamarin.AndroidX.Lifecycle.LiveData.Core.Ktx => 270
	i64 u0x5bdf16b09da116ab, ; 419: Xamarin.AndroidX.Collection => 245
	i64 u0x5c019d5266093159, ; 420: lib_Xamarin.AndroidX.Lifecycle.Runtime.Ktx.Android.dll.so => 275
	i64 u0x5c30a4a35f9cc8c4, ; 421: lib_System.Reflection.Extensions.dll.so => 94
	i64 u0x5c393624b8176517, ; 422: lib_Microsoft.Extensions.Logging.dll.so => 210
	i64 u0x5c53c29f5073b0c9, ; 423: System.Diagnostics.FileVersionInfo => 28
	i64 u0x5c87463c575c7616, ; 424: lib_System.Globalization.Extensions.dll.so => 41
	i64 u0x5d0a4a29b02d9d3c, ; 425: System.Net.WebHeaderCollection.dll => 78
	i64 u0x5d25ef991dd9a85c, ; 426: Microsoft.AspNetCore.Components.WebView.Maui.dll => 186
	i64 u0x5d40c9b15181641f, ; 427: lib_Xamarin.AndroidX.Emoji2.dll.so => 260
	i64 u0x5d6ca10d35e9485b, ; 428: lib_Xamarin.AndroidX.Concurrent.Futures.dll.so => 248
	i64 u0x5d7ec76c1c703055, ; 429: System.Threading.Tasks.Parallel => 143
	i64 u0x5db0cbbd1028510e, ; 430: lib_System.Runtime.InteropServices.dll.so => 108
	i64 u0x5db30905d3e5013b, ; 431: Xamarin.AndroidX.Collection.Jvm.dll => 246
	i64 u0x5e467bc8f09ad026, ; 432: System.Collections.Specialized.dll => 11
	i64 u0x5e5173b3208d97e7, ; 433: System.Runtime.Handles.dll => 105
	i64 u0x5ea92fdb19ec8c4c, ; 434: System.Text.Encodings.Web.dll => 137
	i64 u0x5eb8046dd40e9ac3, ; 435: System.ComponentModel.Primitives => 16
	i64 u0x5ec272d219c9aba4, ; 436: System.Security.Cryptography.Csp.dll => 122
	i64 u0x5eee1376d94c7f5e, ; 437: System.Net.HttpListener.dll => 66
	i64 u0x5f36ccf5c6a57e24, ; 438: System.Xml.ReaderWriter.dll => 156
	i64 u0x5f4294b9b63cb842, ; 439: System.Data.Common => 22
	i64 u0x5f7399e166075632, ; 440: lib_SQLitePCLRaw.lib.e_sqlite3.android.dll.so => 227
	i64 u0x5f9a2d823f664957, ; 441: lib-el-Microsoft.Maui.Controls.resources.dll.so => 354
	i64 u0x5fa6da9c3cd8142a, ; 442: lib_Xamarin.KotlinX.Serialization.Core.dll.so => 317
	i64 u0x5fac98e0b37a5b9d, ; 443: System.Runtime.CompilerServices.Unsafe.dll => 102
	i64 u0x609f4b7b63d802d4, ; 444: lib_Microsoft.Extensions.DependencyInjection.dll.so => 200
	i64 u0x60cd4e33d7e60134, ; 445: Xamarin.KotlinX.Coroutines.Core.Jvm => 316
	i64 u0x60f62d786afcf130, ; 446: System.Memory => 63
	i64 u0x61bb78c89f867353, ; 447: System.IO => 58
	i64 u0x61be8d1299194243, ; 448: Microsoft.Maui.Controls.Xaml => 217
	i64 u0x61d2cba29557038f, ; 449: de/Microsoft.Maui.Controls.resources => 353
	i64 u0x61d88f399afb2f45, ; 450: lib_System.Runtime.Loader.dll.so => 110
	i64 u0x622eef6f9e59068d, ; 451: System.Private.CoreLib => 172
	i64 u0x63d5e3aa4ef9b931, ; 452: Xamarin.KotlinX.Coroutines.Android.dll => 314
	i64 u0x63f1f6883c1e23c2, ; 453: lib_System.Collections.Immutable.dll.so => 9
	i64 u0x6400f68068c1e9f1, ; 454: Xamarin.Google.Android.Material.dll => 303
	i64 u0x640e3b14dbd325c2, ; 455: System.Security.Cryptography.Algorithms.dll => 120
	i64 u0x64587004560099b9, ; 456: System.Reflection => 98
	i64 u0x64b1529a438a3c45, ; 457: lib_System.Runtime.Handles.dll.so => 105
	i64 u0x64f1b225f2d92d80, ; 458: lib-it-Heron.MudCalendar.resources.dll.so => 332
	i64 u0x6565fba2cd8f235b, ; 459: Xamarin.AndroidX.Lifecycle.ViewModel.Ktx => 278
	i64 u0x65ecac39144dd3cc, ; 460: Microsoft.Maui.Controls.dll => 216
	i64 u0x65ece51227bfa724, ; 461: lib_System.Runtime.Numerics.dll.so => 111
	i64 u0x661722438787b57f, ; 462: Xamarin.AndroidX.Annotation.Jvm.dll => 238
	i64 u0x6679b2337ee6b22a, ; 463: lib_System.IO.FileSystem.Primitives.dll.so => 49
	i64 u0x6692e924eade1b29, ; 464: lib_System.Console.dll.so => 20
	i64 u0x66a4e5c6a3fb0bae, ; 465: lib_Xamarin.AndroidX.Lifecycle.ViewModel.Android.dll.so => 277
	i64 u0x66d13304ce1a3efa, ; 466: Xamarin.AndroidX.CursorAdapter => 255
	i64 u0x674303f65d8fad6f, ; 467: lib_System.Net.Quic.dll.so => 72
	i64 u0x6756ca4cad62e9d6, ; 468: lib_Xamarin.AndroidX.ConstraintLayout.Core.dll.so => 250
	i64 u0x67c0802770244408, ; 469: System.Windows.dll => 154
	i64 u0x68100b69286e27cd, ; 470: lib_System.Formats.Tar.dll.so => 39
	i64 u0x68558ec653afa616, ; 471: lib-da-Microsoft.Maui.Controls.resources.dll.so => 352
	i64 u0x6857d56b8e8b4bb6, ; 472: lib_Microsoft.AspNetCore.Metadata.dll.so => 187
	i64 u0x685d3fee735a9510, ; 473: pl/Heron.MudCalendar.resources => 339
	i64 u0x6872ec7a2e36b1ac, ; 474: System.Drawing.Primitives.dll => 35
	i64 u0x68bb2c417aa9b61c, ; 475: Xamarin.KotlinX.AtomicFU.dll => 312
	i64 u0x68bc112f31552571, ; 476: hr/Heron.MudCalendar.resources => 329
	i64 u0x68fbbbe2eb455198, ; 477: System.Formats.Asn1 => 38
	i64 u0x69063fc0ba8e6bdd, ; 478: he/Microsoft.Maui.Controls.resources.dll => 358
	i64 u0x699dffb2427a2d71, ; 479: SQLitePCLRaw.lib.e_sqlite3.android.dll => 227
	i64 u0x69a3e26c76f6eec4, ; 480: Xamarin.AndroidX.Window.Extensions.Core.Core.dll => 302
	i64 u0x6a4d7577b2317255, ; 481: System.Runtime.InteropServices.dll => 108
	i64 u0x6ace3b74b15ee4a4, ; 482: nb/Microsoft.Maui.Controls.resources => 367
	i64 u0x6afcedb171067e2b, ; 483: System.Core.dll => 21
	i64 u0x6b3957d8904a28fa, ; 484: hu/Heron.MudCalendar.resources => 330
	i64 u0x6b4562149a70e343, ; 485: lib-ro-Heron.MudCalendar.resources.dll.so => 341
	i64 u0x6bef98e124147c24, ; 486: Xamarin.Jetbrains.Annotations => 309
	i64 u0x6c46bd19605219e3, ; 487: Microsoft.Extensions.Localization => 208
	i64 u0x6c50116cd1610c78, ; 488: lv/Heron.MudCalendar.resources.dll => 336
	i64 u0x6ce874bff138ce2b, ; 489: Xamarin.AndroidX.Lifecycle.ViewModel.dll => 276
	i64 u0x6d12bfaa99c72b1f, ; 490: lib_Microsoft.Maui.Graphics.dll.so => 220
	i64 u0x6d70755158ca866e, ; 491: lib_System.ComponentModel.EventBasedAsync.dll.so => 15
	i64 u0x6d79993361e10ef2, ; 492: Microsoft.Extensions.Primitives => 214
	i64 u0x6d7eeca99577fc8b, ; 493: lib_System.Net.WebProxy.dll.so => 79
	i64 u0x6d8515b19946b6a2, ; 494: System.Net.WebProxy.dll => 79
	i64 u0x6d86d56b84c8eb71, ; 495: lib_Xamarin.AndroidX.CursorAdapter.dll.so => 255
	i64 u0x6d9bea6b3e895cf7, ; 496: Microsoft.Extensions.Primitives.dll => 214
	i64 u0x6e25a02c3833319a, ; 497: lib_Xamarin.AndroidX.Navigation.Fragment.dll.so => 282
	i64 u0x6e79c6bd8627412a, ; 498: Xamarin.AndroidX.SavedState.SavedState.Ktx => 289
	i64 u0x6e838d9a2a6f6c9e, ; 499: lib_System.ValueTuple.dll.so => 151
	i64 u0x6e861768475de8a0, ; 500: sv/Heron.MudCalendar.resources.dll => 345
	i64 u0x6e9965ce1095e60a, ; 501: lib_System.Core.dll.so => 21
	i64 u0x6edd9f1087967ba3, ; 502: cs/Heron.MudCalendar.resources.dll => 320
	i64 u0x6f22814d1282648d, ; 503: de/Heron.MudCalendar.resources => 322
	i64 u0x6fd2265da78b93a4, ; 504: lib_Microsoft.Maui.dll.so => 218
	i64 u0x6fdfc7de82c33008, ; 505: cs/Microsoft.Maui.Controls.resources => 351
	i64 u0x6ffc4967cc47ba57, ; 506: System.IO.FileSystem.Watcher.dll => 50
	i64 u0x701cd46a1c25a5fe, ; 507: System.IO.FileSystem.dll => 51
	i64 u0x70642994ea8387e4, ; 508: lib-pt-Heron.MudCalendar.resources.dll.so => 340
	i64 u0x70e99f48c05cb921, ; 509: tr/Microsoft.Maui.Controls.resources.dll => 377
	i64 u0x70fd3deda22442d2, ; 510: lib-nb-Microsoft.Maui.Controls.resources.dll.so => 367
	i64 u0x71485e7ffdb4b958, ; 511: System.Reflection.Extensions => 94
	i64 u0x7162a2fce67a945f, ; 512: lib_Xamarin.Android.Glide.Annotations.dll.so => 231
	i64 u0x71a495ea3761dde8, ; 513: lib-it-Microsoft.Maui.Controls.resources.dll.so => 363
	i64 u0x71ad672adbe48f35, ; 514: System.ComponentModel.Primitives.dll => 16
	i64 u0x720f102581a4a5c8, ; 515: Xamarin.AndroidX.Core.ViewTree => 254
	i64 u0x725f5a9e82a45c81, ; 516: System.Security.Cryptography.Encoding => 123
	i64 u0x72b1fb4109e08d7b, ; 517: lib-hr-Microsoft.Maui.Controls.resources.dll.so => 360
	i64 u0x72d023837237a7db, ; 518: lib-es-Heron.MudCalendar.resources.dll.so => 324
	i64 u0x72e0300099accce1, ; 519: System.Xml.XPath.XDocument => 159
	i64 u0x730bfb248998f67a, ; 520: System.IO.Compression.ZipFile => 45
	i64 u0x732b2d67b9e5c47b, ; 521: Xamarin.Google.ErrorProne.Annotations.dll => 306
	i64 u0x734b76fdc0dc05bb, ; 522: lib_GoogleGson.dll.so => 178
	i64 u0x73a6be34e822f9d1, ; 523: lib_System.Runtime.Serialization.dll.so => 116
	i64 u0x73e4ce94e2eb6ffc, ; 524: lib_System.Memory.dll.so => 63
	i64 u0x73f2645914262879, ; 525: lib_Microsoft.EntityFrameworkCore.Sqlite.dll.so => 192
	i64 u0x743a1eccf080489a, ; 526: WindowsBase.dll => 165
	i64 u0x755a91767330b3d4, ; 527: lib_Microsoft.Extensions.Configuration.dll.so => 195
	i64 u0x75c326eb821b85c4, ; 528: lib_System.ComponentModel.DataAnnotations.dll.so => 14
	i64 u0x76012e7334db86e5, ; 529: lib_Xamarin.AndroidX.SavedState.dll.so => 288
	i64 u0x76a8cc979fbb4314, ; 530: fi/Heron.MudCalendar.resources.dll => 327
	i64 u0x76ca07b878f44da0, ; 531: System.Runtime.Numerics.dll => 111
	i64 u0x7736c8a96e51a061, ; 532: lib_Xamarin.AndroidX.Annotation.Jvm.dll.so => 238
	i64 u0x776840fa11398166, ; 533: lib-lv-Heron.MudCalendar.resources.dll.so => 336
	i64 u0x778a805e625329ef, ; 534: System.Linq.Parallel => 60
	i64 u0x779290cc2b801eb7, ; 535: Xamarin.KotlinX.AtomicFU.Jvm => 313
	i64 u0x779f67ad3b8efbd5, ; 536: Microsoft.Extensions.Configuration.Json.dll => 199
	i64 u0x77f8a4acc2fdc449, ; 537: System.Security.Cryptography.Cng.dll => 121
	i64 u0x780bc73597a503a9, ; 538: lib-ms-Microsoft.Maui.Controls.resources.dll.so => 366
	i64 u0x782c5d8eb99ff201, ; 539: lib_Microsoft.VisualBasic.Core.dll.so => 2
	i64 u0x783606d1e53e7a1a, ; 540: th/Microsoft.Maui.Controls.resources.dll => 376
	i64 u0x7861f26fb1640c86, ; 541: nl/Heron.MudCalendar.resources.dll => 338
	i64 u0x78a45e51311409b6, ; 542: Xamarin.AndroidX.Fragment.dll => 263
	i64 u0x78cc93349fda3ca8, ; 543: et/Heron.MudCalendar.resources => 325
	i64 u0x78ed4ab8f9d800a1, ; 544: Xamarin.AndroidX.Lifecycle.ViewModel => 276
	i64 u0x7935f42c469c3d77, ; 545: lib-ja-Heron.MudCalendar.resources.dll.so => 333
	i64 u0x79c1a7656f685432, ; 546: Markdig => 180
	i64 u0x79ca913371b4f492, ; 547: lib_Blazorise.Icons.FontAwesome.dll.so => 176
	i64 u0x7a39601d6f0bb831, ; 548: lib_Xamarin.KotlinX.AtomicFU.dll.so => 312
	i64 u0x7a5207a7c82d30b4, ; 549: lib_Xamarin.JSpecify.dll.so => 310
	i64 u0x7a71889545dcdb00, ; 550: lib_Microsoft.AspNetCore.Components.WebView.dll.so => 185
	i64 u0x7a7e7eddf79c5d26, ; 551: lib_Xamarin.AndroidX.Lifecycle.ViewModel.dll.so => 276
	i64 u0x7a9a57d43b0845fa, ; 552: System.AppContext => 6
	i64 u0x7ad0f4f1e5d08183, ; 553: Xamarin.AndroidX.Collection.dll => 245
	i64 u0x7adb8da2ac89b647, ; 554: fi/Microsoft.Maui.Controls.resources.dll => 356
	i64 u0x7b13d9eaa944ade8, ; 555: Xamarin.AndroidX.DynamicAnimation.dll => 259
	i64 u0x7b150145c0a9058c, ; 556: Microsoft.Data.Sqlite => 188
	i64 u0x7bef86a4335c4870, ; 557: System.ComponentModel.TypeConverter => 17
	i64 u0x7c0820144cd34d6a, ; 558: sk/Microsoft.Maui.Controls.resources.dll => 374
	i64 u0x7c2a0bd1e0f988fc, ; 559: lib-de-Microsoft.Maui.Controls.resources.dll.so => 353
	i64 u0x7c41d387501568ba, ; 560: System.Net.WebClient.dll => 77
	i64 u0x7c482cd79bd24b13, ; 561: lib_Xamarin.AndroidX.ConstraintLayout.dll.so => 249
	i64 u0x7c4867f3cb880d2f, ; 562: Microsoft.AspNetCore.Metadata => 187
	i64 u0x7cd2ec8eaf5241cd, ; 563: System.Security.dll => 131
	i64 u0x7cf9ae50dd350622, ; 564: Xamarin.Jetbrains.Annotations.dll => 309
	i64 u0x7d3dd5337438e550, ; 565: lib-id-Heron.MudCalendar.resources.dll.so => 331
	i64 u0x7d649b75d580bb42, ; 566: ms/Microsoft.Maui.Controls.resources.dll => 366
	i64 u0x7d8b5821548f89e7, ; 567: Microsoft.AspNetCore.Components.Forms => 183
	i64 u0x7d8ee2bdc8e3aad1, ; 568: System.Numerics.Vectors => 83
	i64 u0x7df5df8db8eaa6ac, ; 569: Microsoft.Extensions.Logging.Debug => 212
	i64 u0x7dfc3d6d9d8d7b70, ; 570: System.Collections => 12
	i64 u0x7e2e564fa2f76c65, ; 571: lib_System.Diagnostics.Tracing.dll.so => 34
	i64 u0x7e302e110e1e1346, ; 572: lib_System.Security.Claims.dll.so => 119
	i64 u0x7e4465b3f78ad8d0, ; 573: Xamarin.KotlinX.Serialization.Core.dll => 317
	i64 u0x7e571cad5915e6c3, ; 574: lib_Xamarin.AndroidX.Lifecycle.Process.dll.so => 271
	i64 u0x7e5c2790fae7b70d, ; 575: ru/Heron.MudCalendar.resources.dll => 342
	i64 u0x7e6b1ca712437d7d, ; 576: Xamarin.AndroidX.Emoji2.ViewsHelper => 261
	i64 u0x7e946809d6008ef2, ; 577: lib_System.ObjectModel.dll.so => 85
	i64 u0x7ea0272c1b4a9635, ; 578: lib_Xamarin.Android.Glide.dll.so => 230
	i64 u0x7ecc13347c8fd849, ; 579: lib_System.ComponentModel.dll.so => 18
	i64 u0x7f00ddd9b9ca5a13, ; 580: Xamarin.AndroidX.ViewPager.dll => 299
	i64 u0x7f9351cd44b1273f, ; 581: Microsoft.Extensions.Configuration.Abstractions => 196
	i64 u0x7fbd557c99b3ce6f, ; 582: lib_Xamarin.AndroidX.Lifecycle.LiveData.Core.dll.so => 269
	i64 u0x8076a9a44a2ca331, ; 583: System.Net.Quic => 72
	i64 u0x80da183a87731838, ; 584: System.Reflection.Metadata => 95
	i64 u0x80fa55b6d1b0be99, ; 585: SQLitePCLRaw.provider.e_sqlite3 => 228
	i64 u0x8101a73bd4533440, ; 586: Microsoft.AspNetCore.Components.Web => 184
	i64 u0x812c069d5cdecc17, ; 587: System.dll => 164
	i64 u0x81381be520a60adb, ; 588: Xamarin.AndroidX.Interpolator.dll => 265
	i64 u0x813c37f4153617a4, ; 589: hr/Heron.MudCalendar.resources.dll => 329
	i64 u0x8148a1fb34fceb7c, ; 590: Microsoft.Extensions.Localization.Abstractions => 209
	i64 u0x815c21fec5af7b02, ; 591: el/Heron.MudCalendar.resources => 323
	i64 u0x81657cec2b31e8aa, ; 592: System.Net => 82
	i64 u0x81ab745f6c0f5ce6, ; 593: zh-Hant/Microsoft.Maui.Controls.resources => 382
	i64 u0x81b5e6b2b3aa5dd8, ; 594: lib-sk-Heron.MudCalendar.resources.dll.so => 343
	i64 u0x8277f2be6b5ce05f, ; 595: Xamarin.AndroidX.AppCompat => 239
	i64 u0x828f06563b30bc50, ; 596: lib_Xamarin.AndroidX.CardView.dll.so => 244
	i64 u0x82920a8d9194a019, ; 597: Xamarin.KotlinX.AtomicFU.Jvm.dll => 313
	i64 u0x82b399cb01b531c4, ; 598: lib_System.Web.dll.so => 153
	i64 u0x82df8f5532a10c59, ; 599: lib_System.Drawing.dll.so => 36
	i64 u0x82f0b6e911d13535, ; 600: lib_System.Transactions.dll.so => 150
	i64 u0x82f6403342e12049, ; 601: uk/Microsoft.Maui.Controls.resources => 378
	i64 u0x83c14ba66c8e2b8c, ; 602: zh-Hans/Microsoft.Maui.Controls.resources => 381
	i64 u0x83de69860da6cbdd, ; 603: Microsoft.Extensions.FileProviders.Composite => 204
	i64 u0x842bb36a620eaeb4, ; 604: lib-et-Heron.MudCalendar.resources.dll.so => 325
	i64 u0x846ce984efea52c7, ; 605: System.Threading.Tasks.Parallel.dll => 143
	i64 u0x84ae73148a4557d2, ; 606: lib_System.IO.Pipes.dll.so => 56
	i64 u0x84b01102c12a9232, ; 607: System.Runtime.Serialization.Json.dll => 113
	i64 u0x84cd5cdec0f54bcc, ; 608: lib_Microsoft.EntityFrameworkCore.Relational.dll.so => 191
	i64 u0x850c5ba0b57ce8e7, ; 609: lib_Xamarin.AndroidX.Collection.dll.so => 245
	i64 u0x851d02edd334b044, ; 610: Xamarin.AndroidX.VectorDrawable => 296
	i64 u0x85c919db62150978, ; 611: Xamarin.AndroidX.Transition.dll => 295
	i64 u0x865f2d15dcf2b8bd, ; 612: sk/Heron.MudCalendar.resources.dll => 343
	i64 u0x8662aaeb94fef37f, ; 613: lib_System.Dynamic.Runtime.dll.so => 37
	i64 u0x86a909228dc7657b, ; 614: lib-zh-Hant-Microsoft.Maui.Controls.resources.dll.so => 382
	i64 u0x86b3e00c36b84509, ; 615: Microsoft.Extensions.Configuration.dll => 195
	i64 u0x86b62cb077ec4fd7, ; 616: System.Runtime.Serialization.Xml => 115
	i64 u0x8704193f462e892e, ; 617: lib_Microsoft.Extensions.FileSystemGlobbing.dll.so => 207
	i64 u0x8706ffb12bf3f53d, ; 618: Xamarin.AndroidX.Annotation.Experimental => 237
	i64 u0x872a5b14c18d328c, ; 619: System.ComponentModel.DataAnnotations => 14
	i64 u0x872fb9615bc2dff0, ; 620: Xamarin.Android.Glide.Annotations.dll => 231
	i64 u0x877aebad147a58a0, ; 621: lib-el-Heron.MudCalendar.resources.dll.so => 323
	i64 u0x87c4b8a492b176ad, ; 622: Microsoft.EntityFrameworkCore.Abstractions => 190
	i64 u0x87c69b87d9283884, ; 623: lib_System.Threading.Thread.dll.so => 145
	i64 u0x87f6569b25707834, ; 624: System.IO.Compression.Brotli.dll => 43
	i64 u0x8842b3a5d2d3fb36, ; 625: Microsoft.Maui.Essentials => 219
	i64 u0x88926583efe7ee86, ; 626: Xamarin.AndroidX.Activity.Ktx.dll => 235
	i64 u0x88ba6bc4f7762b03, ; 627: lib_System.Reflection.dll.so => 98
	i64 u0x88bda98e0cffb7a9, ; 628: lib_Xamarin.KotlinX.Coroutines.Core.Jvm.dll.so => 316
	i64 u0x8930322c7bd8f768, ; 629: netstandard => 167
	i64 u0x896399df23d539bd, ; 630: ja/Heron.MudCalendar.resources => 333
	i64 u0x897a606c9e39c75f, ; 631: lib_System.ComponentModel.Primitives.dll.so => 16
	i64 u0x89911a22005b92b7, ; 632: System.IO.FileSystem.DriveInfo.dll => 48
	i64 u0x89c5188089ec2cd5, ; 633: lib_System.Runtime.InteropServices.RuntimeInformation.dll.so => 107
	i64 u0x8a1246f49d11a347, ; 634: lib_Markdig.dll.so => 180
	i64 u0x8a19e3dc71b34b2c, ; 635: System.Reflection.TypeExtensions.dll => 97
	i64 u0x8a399a706fcbce4b, ; 636: Microsoft.Extensions.Caching.Abstractions => 193
	i64 u0x8ad229ea26432ee2, ; 637: Xamarin.AndroidX.Loader => 280
	i64 u0x8af9e3782853d4e6, ; 638: lv/Heron.MudCalendar.resources => 336
	i64 u0x8b4ff5d0fdd5faa1, ; 639: lib_System.Diagnostics.DiagnosticSource.dll.so => 27
	i64 u0x8b541d476eb3774c, ; 640: System.Security.Principal.Windows => 128
	i64 u0x8b8d01333a96d0b5, ; 641: System.Diagnostics.Process.dll => 29
	i64 u0x8b9ceca7acae3451, ; 642: lib-he-Microsoft.Maui.Controls.resources.dll.so => 358
	i64 u0x8c575135aa1ccef4, ; 643: Microsoft.Extensions.FileProviders.Abstractions => 203
	i64 u0x8cb8f612b633affb, ; 644: Xamarin.AndroidX.SavedState.SavedState.Ktx.dll => 289
	i64 u0x8cdfdb4ce85fb925, ; 645: lib_System.Security.Principal.Windows.dll.so => 128
	i64 u0x8cdfe7b8f4caa426, ; 646: System.IO.Compression.FileSystem => 44
	i64 u0x8d0f420977c2c1c7, ; 647: Xamarin.AndroidX.CursorAdapter.dll => 255
	i64 u0x8d52a25632e81824, ; 648: Microsoft.EntityFrameworkCore.Sqlite.dll => 192
	i64 u0x8d52f7ea2796c531, ; 649: Xamarin.AndroidX.Emoji2.dll => 260
	i64 u0x8d7b8ab4b3310ead, ; 650: System.Threading => 148
	i64 u0x8da188285aadfe8e, ; 651: System.Collections.Concurrent => 8
	i64 u0x8ed807bfe9858dfc, ; 652: Xamarin.AndroidX.Navigation.Common => 281
	i64 u0x8ee08b8194a30f48, ; 653: lib-hi-Microsoft.Maui.Controls.resources.dll.so => 359
	i64 u0x8ef7601039857a44, ; 654: lib-ro-Microsoft.Maui.Controls.resources.dll.so => 372
	i64 u0x8ef9414937d93a0a, ; 655: SQLitePCLRaw.core.dll => 226
	i64 u0x8f32c6f611f6ffab, ; 656: pt/Microsoft.Maui.Controls.resources.dll => 371
	i64 u0x8f44b45eb046bbd1, ; 657: System.ServiceModel.Web.dll => 132
	i64 u0x8f8829d21c8985a4, ; 658: lib-pt-BR-Microsoft.Maui.Controls.resources.dll.so => 370
	i64 u0x8fbf5b0114c6dcef, ; 659: System.Globalization.dll => 42
	i64 u0x8fcc8c2a81f3d9e7, ; 660: Xamarin.KotlinX.Serialization.Core => 317
	i64 u0x8fd27d934d7b3a55, ; 661: SQLitePCLRaw.core => 226
	i64 u0x8ffcff6c9fd3c509, ; 662: pt/Heron.MudCalendar.resources.dll => 340
	i64 u0x90263f8448b8f572, ; 663: lib_System.Diagnostics.TraceSource.dll.so => 33
	i64 u0x903101b46fb73a04, ; 664: _Microsoft.Android.Resource.Designer => 383
	i64 u0x90393bd4865292f3, ; 665: lib_System.IO.Compression.dll.so => 46
	i64 u0x905e2b8e7ae91ae6, ; 666: System.Threading.Tasks.Extensions.dll => 142
	i64 u0x90634f86c5ebe2b5, ; 667: Xamarin.AndroidX.Lifecycle.ViewModel.Android => 277
	i64 u0x907b636704ad79ef, ; 668: lib_Microsoft.Maui.Controls.Xaml.dll.so => 217
	i64 u0x90e74774314ffa0a, ; 669: nb/Heron.MudCalendar.resources => 337
	i64 u0x90e9efbfd68593e0, ; 670: lib_Xamarin.AndroidX.Lifecycle.LiveData.dll.so => 268
	i64 u0x91418dc638b29e68, ; 671: lib_Xamarin.AndroidX.CustomView.dll.so => 256
	i64 u0x914647982e998267, ; 672: Microsoft.Extensions.Configuration.Json => 199
	i64 u0x9157bd523cd7ed36, ; 673: lib_System.Text.Json.dll.so => 229
	i64 u0x91a74f07b30d37e2, ; 674: System.Linq.dll => 62
	i64 u0x91cb86ea3b17111d, ; 675: System.ServiceModel.Web => 132
	i64 u0x91fa41a87223399f, ; 676: ca/Microsoft.Maui.Controls.resources.dll => 350
	i64 u0x92054e486c0c7ea7, ; 677: System.IO.FileSystem.DriveInfo => 48
	i64 u0x928614058c40c4cd, ; 678: lib_System.Xml.XPath.XDocument.dll.so => 159
	i64 u0x92b138fffca2b01e, ; 679: lib_Xamarin.AndroidX.Arch.Core.Runtime.dll.so => 242
	i64 u0x92dfc2bfc6c6a888, ; 680: Xamarin.AndroidX.Lifecycle.LiveData => 268
	i64 u0x933da2c779423d68, ; 681: Xamarin.Android.Glide.Annotations => 231
	i64 u0x9388aad9b7ae40ce, ; 682: lib_Xamarin.AndroidX.Lifecycle.Common.dll.so => 266
	i64 u0x93cfa73ab28d6e35, ; 683: ms/Microsoft.Maui.Controls.resources => 366
	i64 u0x941c00d21e5c0679, ; 684: lib_Xamarin.AndroidX.Transition.dll.so => 295
	i64 u0x944077d8ca3c6580, ; 685: System.IO.Compression.dll => 46
	i64 u0x948cffedc8ed7960, ; 686: System.Xml => 163
	i64 u0x94c8990839c4bdb1, ; 687: lib_Xamarin.AndroidX.Interpolator.dll.so => 265
	i64 u0x95b1b6bca39c83f0, ; 688: MudBlazor.dll => 221
	i64 u0x95ce5ef8874d2e71, ; 689: Blazorise.dll => 174
	i64 u0x967fc325e09bfa8c, ; 690: es/Microsoft.Maui.Controls.resources => 355
	i64 u0x9686161486d34b81, ; 691: lib_Xamarin.AndroidX.ExifInterface.dll.so => 262
	i64 u0x9732d8dbddea3d9a, ; 692: id/Microsoft.Maui.Controls.resources => 362
	i64 u0x978be80e5210d31b, ; 693: Microsoft.Maui.Graphics.dll => 220
	i64 u0x97b8c771ea3e4220, ; 694: System.ComponentModel.dll => 18
	i64 u0x97e144c9d3c6976e, ; 695: System.Collections.Concurrent.dll => 8
	i64 u0x984184e3c70d4419, ; 696: GoogleGson => 178
	i64 u0x9843944103683dd3, ; 697: Xamarin.AndroidX.Core.Core.Ktx => 253
	i64 u0x98d720cc4597562c, ; 698: System.Security.Cryptography.OpenSsl => 124
	i64 u0x991d510397f92d9d, ; 699: System.Linq.Expressions => 59
	i64 u0x996ceeb8a3da3d67, ; 700: System.Threading.Overlapped.dll => 140
	i64 u0x99a00ca5270c6878, ; 701: Xamarin.AndroidX.Navigation.Runtime => 283
	i64 u0x99cdc6d1f2d3a72f, ; 702: ko/Microsoft.Maui.Controls.resources.dll => 365
	i64 u0x9a01b1da98b6ee10, ; 703: Xamarin.AndroidX.Lifecycle.Runtime.dll => 272
	i64 u0x9a5ccc274fd6e6ee, ; 704: Jsr305Binding.dll => 304
	i64 u0x9ae6940b11c02876, ; 705: lib_Xamarin.AndroidX.Window.dll.so => 301
	i64 u0x9b211a749105beac, ; 706: System.Transactions.Local => 149
	i64 u0x9b8734714671022d, ; 707: System.Threading.Tasks.Dataflow.dll => 141
	i64 u0x9bc6aea27fbf034f, ; 708: lib_Xamarin.KotlinX.Coroutines.Core.dll.so => 315
	i64 u0x9bd8cc74558ad4c7, ; 709: Xamarin.KotlinX.AtomicFU => 312
	i64 u0x9c244ac7cda32d26, ; 710: System.Security.Cryptography.X509Certificates.dll => 126
	i64 u0x9c465f280cf43733, ; 711: lib_Xamarin.KotlinX.Coroutines.Android.dll.so => 314
	i64 u0x9c8f6872beab6408, ; 712: System.Xml.XPath.XDocument.dll => 159
	i64 u0x9ce01cf91101ae23, ; 713: System.Xml.XmlDocument => 161
	i64 u0x9d128180c81d7ce6, ; 714: Xamarin.AndroidX.CustomView.PoolingContainer => 257
	i64 u0x9d4934796c41e383, ; 715: de/Heron.MudCalendar.resources.dll => 322
	i64 u0x9d5dbcf5a48583fe, ; 716: lib_Xamarin.AndroidX.Activity.dll.so => 234
	i64 u0x9d74dee1a7725f34, ; 717: Microsoft.Extensions.Configuration.Abstractions.dll => 196
	i64 u0x9d80e8f1975c591b, ; 718: lib-fr-Heron.MudCalendar.resources.dll.so => 328
	i64 u0x9e4534b6adaf6e84, ; 719: nl/Microsoft.Maui.Controls.resources => 368
	i64 u0x9e4b95dec42769f7, ; 720: System.Diagnostics.Debug.dll => 26
	i64 u0x9eaf1efdf6f7267e, ; 721: Xamarin.AndroidX.Navigation.Common.dll => 281
	i64 u0x9ef542cf1f78c506, ; 722: Xamarin.AndroidX.Lifecycle.LiveData.Core => 269
	i64 u0x9fbb2961ca18e5c2, ; 723: Microsoft.Extensions.FileProviders.Physical.dll => 206
	i64 u0xa00832eb975f56a8, ; 724: lib_System.Net.dll.so => 82
	i64 u0xa0ad78236b7b267f, ; 725: Xamarin.AndroidX.Window => 301
	i64 u0xa0d8259f4cc284ec, ; 726: lib_System.Security.Cryptography.dll.so => 127
	i64 u0xa0e17ca50c77a225, ; 727: lib_Xamarin.Google.Crypto.Tink.Android.dll.so => 305
	i64 u0xa0ff9b3e34d92f11, ; 728: lib_System.Resources.Writer.dll.so => 101
	i64 u0xa12fbfb4da97d9f3, ; 729: System.Threading.Timer.dll => 147
	i64 u0xa1440773ee9d341e, ; 730: Xamarin.Google.Android.Material => 303
	i64 u0xa1b9d7c27f47219f, ; 731: Xamarin.AndroidX.Navigation.UI.dll => 284
	i64 u0xa2572680829d2c7c, ; 732: System.IO.Pipelines.dll => 54
	i64 u0xa26597e57ee9c7f6, ; 733: System.Xml.XmlDocument.dll => 161
	i64 u0xa308401900e5bed3, ; 734: lib_mscorlib.dll.so => 166
	i64 u0xa35eeea065361708, ; 735: QuestPDF => 224
	i64 u0xa395572e7da6c99d, ; 736: lib_System.Security.dll.so => 131
	i64 u0xa3b8104115a36bf6, ; 737: lib_Microsoft.Extensions.FileProviders.Embedded.dll.so => 205
	i64 u0xa3e683f24b43af6f, ; 738: System.Dynamic.Runtime.dll => 37
	i64 u0xa4145becdee3dc4f, ; 739: Xamarin.AndroidX.VectorDrawable.Animated => 297
	i64 u0xa46aa1eaa214539b, ; 740: ko/Microsoft.Maui.Controls.resources => 365
	i64 u0xa4da05bb228051b2, ; 741: lib-da-Heron.MudCalendar.resources.dll.so => 321
	i64 u0xa4e62983cf1e3674, ; 742: Microsoft.AspNetCore.Components.Forms.dll => 183
	i64 u0xa4edc8f2ceae241a, ; 743: System.Data.Common.dll => 22
	i64 u0xa5494f40f128ce6a, ; 744: System.Runtime.Serialization.Formatters.dll => 112
	i64 u0xa54b74df83dce92b, ; 745: System.Reflection.DispatchProxy => 90
	i64 u0xa5b7152421ed6d98, ; 746: lib_System.IO.FileSystem.Watcher.dll.so => 50
	i64 u0xa5c03ddcc00ae713, ; 747: tr/Heron.MudCalendar.resources => 346
	i64 u0xa5c3844f17b822db, ; 748: lib_System.Linq.Parallel.dll.so => 60
	i64 u0xa5ce5c755bde8cb8, ; 749: lib_System.Security.Cryptography.Csp.dll.so => 122
	i64 u0xa5e599d1e0524750, ; 750: System.Numerics.Vectors.dll => 83
	i64 u0xa5f1ba49b85dd355, ; 751: System.Security.Cryptography.dll => 127
	i64 u0xa61975a5a37873ea, ; 752: lib_System.Xml.XmlSerializer.dll.so => 162
	i64 u0xa6593e21584384d2, ; 753: lib_Jsr305Binding.dll.so => 304
	i64 u0xa66cbee0130865f7, ; 754: lib_WindowsBase.dll.so => 165
	i64 u0xa67dbee13e1df9ca, ; 755: Xamarin.AndroidX.SavedState.dll => 288
	i64 u0xa684b098dd27b296, ; 756: lib_Xamarin.AndroidX.Security.SecurityCrypto.dll.so => 290
	i64 u0xa68a420042bb9b1f, ; 757: Xamarin.AndroidX.DrawerLayout.dll => 258
	i64 u0xa6af78eb93dc8bae, ; 758: es/Heron.MudCalendar.resources => 324
	i64 u0xa6d26156d1cacc7c, ; 759: Xamarin.Android.Glide.dll => 230
	i64 u0xa7307a43e69af274, ; 760: sl/Heron.MudCalendar.resources.dll => 344
	i64 u0xa75386b5cb9595aa, ; 761: Xamarin.AndroidX.Lifecycle.Runtime.Android => 273
	i64 u0xa763fbb98df8d9fb, ; 762: lib_Microsoft.Win32.Primitives.dll.so => 4
	i64 u0xa78ce3745383236a, ; 763: Xamarin.AndroidX.Lifecycle.Common.Jvm => 267
	i64 u0xa7c31b56b4dc7b33, ; 764: hu/Microsoft.Maui.Controls.resources => 361
	i64 u0xa7eab29ed44b4e7a, ; 765: Mono.Android.Export => 169
	i64 u0xa8195217cbf017b7, ; 766: Microsoft.VisualBasic.Core => 2
	i64 u0xa82fd211eef00a5b, ; 767: Microsoft.Extensions.FileProviders.Physical => 206
	i64 u0xa859a95830f367ff, ; 768: lib_Xamarin.AndroidX.Lifecycle.ViewModel.Ktx.dll.so => 278
	i64 u0xa87ee216e3c4ee5f, ; 769: pt/Heron.MudCalendar.resources => 340
	i64 u0xa8b52f21e0dbe690, ; 770: System.Runtime.Serialization.dll => 116
	i64 u0xa8ee4ed7de2efaee, ; 771: Xamarin.AndroidX.Annotation.dll => 236
	i64 u0xa95590e7c57438a4, ; 772: System.Configuration => 19
	i64 u0xa968dce0a313d5ba, ; 773: cs/Heron.MudCalendar.resources => 320
	i64 u0xaa2219c8e3449ff5, ; 774: Microsoft.Extensions.Logging.Abstractions => 211
	i64 u0xaa443ac34067eeef, ; 775: System.Private.Xml.dll => 89
	i64 u0xaa52de307ef5d1dd, ; 776: System.Net.Http => 65
	i64 u0xaa5dbc632c94eb6d, ; 777: MyDailyJournal.dll => 0
	i64 u0xaa9a7b0214a5cc5c, ; 778: System.Diagnostics.StackTrace.dll => 30
	i64 u0xaaaf86367285a918, ; 779: Microsoft.Extensions.DependencyInjection.Abstractions.dll => 201
	i64 u0xaae618e546c1931b, ; 780: PSC.Blazor.Components.MarkdownEditor => 223
	i64 u0xaaf84bb3f052a265, ; 781: el/Microsoft.Maui.Controls.resources => 354
	i64 u0xab2d12762830c965, ; 782: lib-de-Heron.MudCalendar.resources.dll.so => 322
	i64 u0xab9af77b5b67a0b8, ; 783: Xamarin.AndroidX.ConstraintLayout.Core => 250
	i64 u0xab9c1b2687d86b0b, ; 784: lib_System.Linq.Expressions.dll.so => 59
	i64 u0xac2af3fa195a15ce, ; 785: System.Runtime.Numerics => 111
	i64 u0xac5376a2a538dc10, ; 786: Xamarin.AndroidX.Lifecycle.LiveData.Core.dll => 269
	i64 u0xac5acae88f60357e, ; 787: System.Diagnostics.Tools.dll => 32
	i64 u0xac66bff05581db64, ; 788: fi/Heron.MudCalendar.resources => 327
	i64 u0xac79c7e46047ad98, ; 789: System.Security.Principal.Windows.dll => 128
	i64 u0xac98d31068e24591, ; 790: System.Xml.XDocument => 158
	i64 u0xacd46e002c3ccb97, ; 791: ro/Microsoft.Maui.Controls.resources => 372
	i64 u0xacdd9e4180d56dda, ; 792: Xamarin.AndroidX.Concurrent.Futures => 248
	i64 u0xacf42eea7ef9cd12, ; 793: System.Threading.Channels => 139
	i64 u0xad89c07347f1bad6, ; 794: nl/Microsoft.Maui.Controls.resources.dll => 368
	i64 u0xadbb53caf78a79d2, ; 795: System.Web.HttpUtility => 152
	i64 u0xadc466ca4b946c5a, ; 796: Blazorise.Bootstrap5.dll => 175
	i64 u0xadc90ab061a9e6e4, ; 797: System.ComponentModel.TypeConverter.dll => 17
	i64 u0xadca1b9030b9317e, ; 798: Xamarin.AndroidX.Collection.Ktx => 247
	i64 u0xadd8eda2edf396ad, ; 799: Xamarin.Android.Glide.GifDecoder => 233
	i64 u0xadf4cf30debbeb9a, ; 800: System.Net.ServicePoint.dll => 75
	i64 u0xadf511667bef3595, ; 801: System.Net.Security => 74
	i64 u0xae0aaa94fdcfce0f, ; 802: System.ComponentModel.EventBasedAsync.dll => 15
	i64 u0xae282bcd03739de7, ; 803: Java.Interop => 168
	i64 u0xae53579c90db1107, ; 804: System.ObjectModel.dll => 85
	i64 u0xaec7c0c7e2ed4575, ; 805: lib_Xamarin.KotlinX.AtomicFU.Jvm.dll.so => 313
	i64 u0xaf12fb8133ac3fbb, ; 806: Microsoft.EntityFrameworkCore.Sqlite => 192
	i64 u0xaf732d0b2193b8f5, ; 807: System.Security.Cryptography.OpenSsl.dll => 124
	i64 u0xafd761c8ba19859b, ; 808: uk/Heron.MudCalendar.resources => 347
	i64 u0xafdb94dbccd9d11c, ; 809: Xamarin.AndroidX.Lifecycle.LiveData.dll => 268
	i64 u0xafe29f45095518e7, ; 810: lib_Xamarin.AndroidX.Lifecycle.ViewModelSavedState.dll.so => 279
	i64 u0xb03ae931fb25607e, ; 811: Xamarin.AndroidX.ConstraintLayout => 249
	i64 u0xb05cc42cd94c6d9d, ; 812: lib-sv-Microsoft.Maui.Controls.resources.dll.so => 375
	i64 u0xb0ac21bec8f428c5, ; 813: Xamarin.AndroidX.Lifecycle.Runtime.Ktx.Android.dll => 275
	i64 u0xb0bb43dc52ea59f9, ; 814: System.Diagnostics.Tracing.dll => 34
	i64 u0xb0bba77bf8cf840c, ; 815: lt/Heron.MudCalendar.resources => 335
	i64 u0xb0d5e66679641fc9, ; 816: lt/Heron.MudCalendar.resources.dll => 335
	i64 u0xb1ccbf6243328d1c, ; 817: Microsoft.AspNetCore.Components => 182
	i64 u0xb1dd05401aa8ee63, ; 818: System.Security.AccessControl => 118
	i64 u0xb220631954820169, ; 819: System.Text.RegularExpressions => 138
	i64 u0xb2376e1dbf8b4ed7, ; 820: System.Security.Cryptography.Csp => 122
	i64 u0xb2a1959fe95c5402, ; 821: lib_System.Runtime.InteropServices.JavaScript.dll.so => 106
	i64 u0xb2a3f67f3bf29fce, ; 822: da/Microsoft.Maui.Controls.resources => 352
	i64 u0xb3874072ee0ecf8c, ; 823: Xamarin.AndroidX.VectorDrawable.Animated.dll => 297
	i64 u0xb3f0a0fcda8d3ebc, ; 824: Xamarin.AndroidX.CardView => 244
	i64 u0xb46be1aa6d4fff93, ; 825: hi/Microsoft.Maui.Controls.resources => 359
	i64 u0xb477491be13109d8, ; 826: ar/Microsoft.Maui.Controls.resources => 349
	i64 u0xb4bd7015ecee9d86, ; 827: System.IO.Pipelines => 54
	i64 u0xb4c53d9749c5f226, ; 828: lib_System.IO.FileSystem.AccessControl.dll.so => 47
	i64 u0xb4ff710863453fda, ; 829: System.Diagnostics.FileVersionInfo.dll => 28
	i64 u0xb5c38bf497a4cfe2, ; 830: lib_System.Threading.Tasks.dll.so => 144
	i64 u0xb5c7fcdafbc67ee4, ; 831: Microsoft.Extensions.Logging.Abstractions.dll => 211
	i64 u0xb5ea31d5244c6626, ; 832: System.Threading.ThreadPool.dll => 146
	i64 u0xb7212c4683a94afe, ; 833: System.Drawing.Primitives => 35
	i64 u0xb7b7753d1f319409, ; 834: sv/Microsoft.Maui.Controls.resources => 375
	i64 u0xb81a2c6e0aee50fe, ; 835: lib_System.Private.CoreLib.dll.so => 172
	i64 u0xb8b0a9b3dfbc5cb7, ; 836: Xamarin.AndroidX.Window.Extensions.Core.Core => 302
	i64 u0xb8c60af47c08d4da, ; 837: System.Net.ServicePoint => 75
	i64 u0xb8e68d20aad91196, ; 838: lib_System.Xml.XPath.dll.so => 160
	i64 u0xb9185c33a1643eed, ; 839: Microsoft.CSharp.dll => 1
	i64 u0xb99b6b68141953b0, ; 840: ja/Heron.MudCalendar.resources.dll => 333
	i64 u0xb9b8001adf4ed7cc, ; 841: lib_Xamarin.AndroidX.SlidingPaneLayout.dll.so => 291
	i64 u0xb9d12ae3f8b699bf, ; 842: lib-nb-Heron.MudCalendar.resources.dll.so => 337
	i64 u0xb9f64d3b230def68, ; 843: lib-pt-Microsoft.Maui.Controls.resources.dll.so => 371
	i64 u0xb9fc3c8a556e3691, ; 844: ja/Microsoft.Maui.Controls.resources => 364
	i64 u0xba4670aa94a2b3c6, ; 845: lib_System.Xml.XDocument.dll.so => 158
	i64 u0xba48785529705af9, ; 846: System.Collections.dll => 12
	i64 u0xba965b8c86359996, ; 847: lib_System.Windows.dll.so => 154
	i64 u0xbaf762c4825c14e9, ; 848: Microsoft.AspNetCore.Components.WebView => 185
	i64 u0xbb286883bc35db36, ; 849: System.Transactions.dll => 150
	i64 u0xbb65706fde942ce3, ; 850: System.Net.Sockets => 76
	i64 u0xbba28979413cad9e, ; 851: lib_System.Runtime.CompilerServices.VisualC.dll.so => 103
	i64 u0xbbd180354b67271a, ; 852: System.Runtime.Serialization.Formatters => 112
	i64 u0xbc22a245dab70cb4, ; 853: lib_SQLitePCLRaw.provider.e_sqlite3.dll.so => 228
	i64 u0xbc260cdba33291a3, ; 854: Xamarin.AndroidX.Arch.Core.Common.dll => 241
	i64 u0xbc3c4e8dffea9d4e, ; 855: Microsoft.AspNetCore.Metadata.dll => 187
	i64 u0xbcd36316d29f27b4, ; 856: lib_Microsoft.AspNetCore.Authorization.dll.so => 181
	i64 u0xbd0e2c0d55246576, ; 857: System.Net.Http.dll => 65
	i64 u0xbd3fbd85b9e1cb29, ; 858: lib_System.Net.HttpListener.dll.so => 66
	i64 u0xbd437a2cdb333d0d, ; 859: Xamarin.AndroidX.ViewPager2 => 300
	i64 u0xbd4f572d2bd0a789, ; 860: System.IO.Compression.ZipFile.dll => 45
	i64 u0xbd5d0b88d3d647a5, ; 861: lib_Xamarin.AndroidX.Browser.dll.so => 243
	i64 u0xbd877b14d0b56392, ; 862: System.Runtime.Intrinsics.dll => 109
	i64 u0xbe65a49036345cf4, ; 863: lib_System.Buffers.dll.so => 7
	i64 u0xbee38d4a88835966, ; 864: Xamarin.AndroidX.AppCompat.AppCompatResources => 240
	i64 u0xbef9919db45b4ca7, ; 865: System.IO.Pipes.AccessControl => 55
	i64 u0xbf0fa68611139208, ; 866: lib_Xamarin.AndroidX.Annotation.dll.so => 236
	i64 u0xbfc1e1fb3095f2b3, ; 867: lib_System.Net.Http.Json.dll.so => 64
	i64 u0xc040a4ab55817f58, ; 868: ar/Microsoft.Maui.Controls.resources.dll => 349
	i64 u0xc07cadab29efeba0, ; 869: Xamarin.AndroidX.Core.Core.Ktx.dll => 253
	i64 u0xc0d928351ab5ca77, ; 870: System.Console.dll => 20
	i64 u0xc0f5a221a9383aea, ; 871: System.Runtime.Intrinsics => 109
	i64 u0xc111030af54d7191, ; 872: System.Resources.Writer => 101
	i64 u0xc12b8b3afa48329c, ; 873: lib_System.Linq.dll.so => 62
	i64 u0xc183ca0b74453aa9, ; 874: lib_System.Threading.Tasks.Dataflow.dll.so => 141
	i64 u0xc1c2cb7af77b8858, ; 875: Microsoft.EntityFrameworkCore => 189
	i64 u0xc1ebdc7e6a943450, ; 876: Microsoft.AspNetCore.Authorization.dll => 181
	i64 u0xc1ff9ae3cdb6e1e6, ; 877: Xamarin.AndroidX.Activity.dll => 234
	i64 u0xc26c064effb1dea9, ; 878: System.Buffers.dll => 7
	i64 u0xc28c50f32f81cc73, ; 879: ja/Microsoft.Maui.Controls.resources.dll => 364
	i64 u0xc2902f6cf5452577, ; 880: lib_Mono.Android.Export.dll.so => 169
	i64 u0xc2a3bca55b573141, ; 881: System.IO.FileSystem.Watcher => 50
	i64 u0xc2bcfec99f69365e, ; 882: Xamarin.AndroidX.ViewPager2.dll => 300
	i64 u0xc3054eabec0bf0af, ; 883: pl/Heron.MudCalendar.resources.dll => 339
	i64 u0xc30b52815b58ac2c, ; 884: lib_System.Runtime.Serialization.Xml.dll.so => 115
	i64 u0xc3492f8f90f96ce4, ; 885: lib_Microsoft.Extensions.DependencyModel.dll.so => 202
	i64 u0xc36d7d89c652f455, ; 886: System.Threading.Overlapped => 140
	i64 u0xc38b5d7cc4abbd1c, ; 887: BCrypt.Net-Next.dll => 173
	i64 u0xc396b285e59e5493, ; 888: GoogleGson.dll => 178
	i64 u0xc39cbcad4ecf1ec0, ; 889: fr/Heron.MudCalendar.resources.dll => 328
	i64 u0xc3c86c1e5e12f03d, ; 890: WindowsBase => 165
	i64 u0xc421b61fd853169d, ; 891: lib_System.Net.WebSockets.Client.dll.so => 80
	i64 u0xc463e077917aa21d, ; 892: System.Runtime.Serialization.Json => 113
	i64 u0xc472ce300460ccb6, ; 893: Microsoft.EntityFrameworkCore.dll => 189
	i64 u0xc4d3858ed4d08512, ; 894: Xamarin.AndroidX.Lifecycle.ViewModelSavedState.dll => 279
	i64 u0xc4d69851fe06342f, ; 895: lib_Microsoft.Extensions.Caching.Memory.dll.so => 194
	i64 u0xc50fded0ded1418c, ; 896: lib_System.ComponentModel.TypeConverter.dll.so => 17
	i64 u0xc519125d6bc8fb11, ; 897: lib_System.Net.Requests.dll.so => 73
	i64 u0xc5293b19e4dc230e, ; 898: Xamarin.AndroidX.Navigation.Fragment => 282
	i64 u0xc5325b2fcb37446f, ; 899: lib_System.Private.Xml.dll.so => 89
	i64 u0xc535cb9a21385d9b, ; 900: lib_Xamarin.Android.Glide.DiskLruCache.dll.so => 232
	i64 u0xc5a0f4b95a699af7, ; 901: lib_System.Private.Uri.dll.so => 87
	i64 u0xc5cdcd5b6277579e, ; 902: lib_System.Security.Cryptography.Algorithms.dll.so => 120
	i64 u0xc5ec286825cb0bf4, ; 903: Xamarin.AndroidX.Tracing.Tracing => 294
	i64 u0xc605c2ca9e2e28a3, ; 904: fa/Heron.MudCalendar.resources => 326
	i64 u0xc659b586d4c229e2, ; 905: Microsoft.Extensions.Configuration.FileExtensions.dll => 198
	i64 u0xc6706bc8aa7fe265, ; 906: Xamarin.AndroidX.Annotation.Jvm => 238
	i64 u0xc7c01e7d7c93a110, ; 907: System.Text.Encoding.Extensions.dll => 135
	i64 u0xc7ce851898a4548e, ; 908: lib_System.Web.HttpUtility.dll.so => 152
	i64 u0xc809d4089d2556b2, ; 909: System.Runtime.InteropServices.JavaScript.dll => 106
	i64 u0xc858a28d9ee5a6c5, ; 910: lib_System.Collections.Specialized.dll.so => 11
	i64 u0xc8ac7c6bf1c2ec51, ; 911: System.Reflection.DispatchProxy.dll => 90
	i64 u0xc9324ec897f09300, ; 912: hu/Heron.MudCalendar.resources.dll => 330
	i64 u0xc96d59cae9848b5c, ; 913: lib-fi-Heron.MudCalendar.resources.dll.so => 327
	i64 u0xc9c62c8f354ac568, ; 914: lib_System.Diagnostics.TextWriterTraceListener.dll.so => 31
	i64 u0xca3110fea81c8916, ; 915: Microsoft.AspNetCore.Components.Web.dll => 184
	i64 u0xca32340d8d54dcd5, ; 916: Microsoft.Extensions.Caching.Memory.dll => 194
	i64 u0xca3a723e7342c5b6, ; 917: lib-tr-Microsoft.Maui.Controls.resources.dll.so => 377
	i64 u0xca5801070d9fccfb, ; 918: System.Text.Encoding => 136
	i64 u0xca5c0406fdba256b, ; 919: lib_BCrypt.Net-Next.dll.so => 173
	i64 u0xcab3493c70141c2d, ; 920: pl/Microsoft.Maui.Controls.resources => 369
	i64 u0xcab69b9a31439815, ; 921: lib_Xamarin.Google.ErrorProne.TypeAnnotations.dll.so => 307
	i64 u0xcacfddc9f7c6de76, ; 922: ro/Microsoft.Maui.Controls.resources.dll => 372
	i64 u0xcadbc92899a777f0, ; 923: Xamarin.AndroidX.Startup.StartupRuntime => 292
	i64 u0xcb45618372c47127, ; 924: Microsoft.EntityFrameworkCore.Relational => 191
	i64 u0xcba1cb79f45292b5, ; 925: Xamarin.Android.Glide.GifDecoder.dll => 233
	i64 u0xcbb5f80c7293e696, ; 926: lib_System.Globalization.Calendars.dll.so => 40
	i64 u0xcbd4fdd9cef4a294, ; 927: lib__Microsoft.Android.Resource.Designer.dll.so => 383
	i64 u0xcc15da1e07bbd994, ; 928: Xamarin.AndroidX.SlidingPaneLayout => 291
	i64 u0xcc2876b32ef2794c, ; 929: lib_System.Text.RegularExpressions.dll.so => 138
	i64 u0xcc5c3bb714c4561e, ; 930: Xamarin.KotlinX.Coroutines.Core.Jvm.dll => 316
	i64 u0xcc76886e09b88260, ; 931: Xamarin.KotlinX.Serialization.Core.Jvm.dll => 318
	i64 u0xcc78c928c792c528, ; 932: ko/Heron.MudCalendar.resources.dll => 334
	i64 u0xcc9fa2923aa1c9ef, ; 933: System.Diagnostics.Contracts.dll => 25
	i64 u0xccf25c4b634ccd3a, ; 934: zh-Hans/Microsoft.Maui.Controls.resources.dll => 381
	i64 u0xcd10a42808629144, ; 935: System.Net.Requests => 73
	i64 u0xcdca1b920e9f53ba, ; 936: Xamarin.AndroidX.Interpolator => 265
	i64 u0xcdd0c48b6937b21c, ; 937: Xamarin.AndroidX.SwipeRefreshLayout => 293
	i64 u0xcf23d8093f3ceadf, ; 938: System.Diagnostics.DiagnosticSource.dll => 27
	i64 u0xcf5ff6b6b2c4c382, ; 939: System.Net.Mail.dll => 67
	i64 u0xcf8fc898f98b0d34, ; 940: System.Private.Xml.Linq => 88
	i64 u0xd04b5f59ed596e31, ; 941: System.Reflection.Metadata.dll => 95
	i64 u0xd063299fcfc0c93f, ; 942: lib_System.Runtime.Serialization.Json.dll.so => 113
	i64 u0xd0de8a113e976700, ; 943: System.Diagnostics.TextWriterTraceListener => 31
	i64 u0xd0fc33d5ae5d4cb8, ; 944: System.Runtime.Extensions => 104
	i64 u0xd1194e1d8a8de83c, ; 945: lib_Xamarin.AndroidX.Lifecycle.Common.Jvm.dll.so => 267
	i64 u0xd12beacdfc14f696, ; 946: System.Dynamic.Runtime => 37
	i64 u0xd198e7ce1b6a8344, ; 947: System.Net.Quic.dll => 72
	i64 u0xd1a91d38b8c1ae5f, ; 948: lib_MyDailyJournal.dll.so => 0
	i64 u0xd2505d8abeed6983, ; 949: lib_Microsoft.AspNetCore.Components.Web.dll.so => 184
	i64 u0xd3144156a3727ebe, ; 950: Xamarin.Google.Guava.ListenableFuture => 308
	i64 u0xd333d0af9e423810, ; 951: System.Runtime.InteropServices => 108
	i64 u0xd33a415cb4278969, ; 952: System.Security.Cryptography.Encoding.dll => 123
	i64 u0xd3426d966bb704f5, ; 953: Xamarin.AndroidX.AppCompat.AppCompatResources.dll => 240
	i64 u0xd3651b6fc3125825, ; 954: System.Private.Uri.dll => 87
	i64 u0xd373685349b1fe8b, ; 955: Microsoft.Extensions.Logging.dll => 210
	i64 u0xd3801faafafb7698, ; 956: System.Private.DataContractSerialization.dll => 86
	i64 u0xd3e4c8d6a2d5d470, ; 957: it/Microsoft.Maui.Controls.resources => 363
	i64 u0xd3edcc1f25459a50, ; 958: System.Reflection.Emit => 93
	i64 u0xd42655883bb8c19f, ; 959: Microsoft.EntityFrameworkCore.Abstractions.dll => 190
	i64 u0xd4645626dffec99d, ; 960: lib_Microsoft.Extensions.DependencyInjection.Abstractions.dll.so => 201
	i64 u0xd46b4a8758d1f3ee, ; 961: Microsoft.Extensions.FileProviders.Composite.dll => 204
	i64 u0xd4fa0abb79079ea9, ; 962: System.Security.Principal.dll => 129
	i64 u0xd5507e11a2b2839f, ; 963: Xamarin.AndroidX.Lifecycle.ViewModelSavedState => 279
	i64 u0xd5d04bef8478ea19, ; 964: Xamarin.AndroidX.Tracing.Tracing.dll => 294
	i64 u0xd60815f26a12e140, ; 965: Microsoft.Extensions.Logging.Debug.dll => 212
	i64 u0xd6694f8359737e4e, ; 966: Xamarin.AndroidX.SavedState => 288
	i64 u0xd6949e129339eae5, ; 967: lib_Xamarin.AndroidX.Core.Core.Ktx.dll.so => 253
	i64 u0xd6d21782156bc35b, ; 968: Xamarin.AndroidX.SwipeRefreshLayout.dll => 293
	i64 u0xd6de019f6af72435, ; 969: Xamarin.AndroidX.ConstraintLayout.Core.dll => 250
	i64 u0xd6f697a581fc6fe3, ; 970: Xamarin.Google.ErrorProne.TypeAnnotations.dll => 307
	i64 u0xd70956d1e6deefb9, ; 971: Jsr305Binding => 304
	i64 u0xd72329819cbbbc44, ; 972: lib_Microsoft.Extensions.Configuration.Abstractions.dll.so => 196
	i64 u0xd72c760af136e863, ; 973: System.Xml.XmlSerializer.dll => 162
	i64 u0xd753f071e44c2a03, ; 974: lib_System.Security.SecureString.dll.so => 130
	i64 u0xd7b3764ada9d341d, ; 975: lib_Microsoft.Extensions.Logging.Abstractions.dll.so => 211
	i64 u0xd7f0088bc5ad71f2, ; 976: Xamarin.AndroidX.VersionedParcelable => 298
	i64 u0xd8fb25e28ae30a12, ; 977: Xamarin.AndroidX.ProfileInstaller.ProfileInstaller.dll => 285
	i64 u0xd96bd86aaeec9e2d, ; 978: Blazorise.Licensing => 177
	i64 u0xda1dfa4c534a9251, ; 979: Microsoft.Extensions.DependencyInjection => 200
	i64 u0xdad05a11827959a3, ; 980: System.Collections.NonGeneric.dll => 10
	i64 u0xdaefdfe71aa53cf9, ; 981: System.IO.FileSystem.Primitives => 49
	i64 u0xdb5383ab5865c007, ; 982: lib-vi-Microsoft.Maui.Controls.resources.dll.so => 379
	i64 u0xdb57ecbe493ca451, ; 983: sl/Heron.MudCalendar.resources => 344
	i64 u0xdb58816721c02a59, ; 984: lib_System.Reflection.Emit.ILGeneration.dll.so => 91
	i64 u0xdbeda89f832aa805, ; 985: vi/Microsoft.Maui.Controls.resources.dll => 379
	i64 u0xdbf2a779fbc3ac31, ; 986: System.Transactions.Local.dll => 149
	i64 u0xdbf9607a441b4505, ; 987: System.Linq => 62
	i64 u0xdbfc90157a0de9b0, ; 988: lib_System.Text.Encoding.dll.so => 136
	i64 u0xdc75032002d1a212, ; 989: lib_System.Transactions.Local.dll.so => 149
	i64 u0xdca8be7403f92d4f, ; 990: lib_System.Linq.Queryable.dll.so => 61
	i64 u0xdce2c53525640bf3, ; 991: Microsoft.Extensions.Logging => 210
	i64 u0xdd2b722d78ef5f43, ; 992: System.Runtime.dll => 117
	i64 u0xdd67031857c72f96, ; 993: lib_System.Text.Encodings.Web.dll.so => 137
	i64 u0xdd70765ad6162057, ; 994: Xamarin.JSpecify => 310
	i64 u0xdd92e229ad292030, ; 995: System.Numerics.dll => 84
	i64 u0xdde30e6b77aa6f6c, ; 996: lib-zh-Hans-Microsoft.Maui.Controls.resources.dll.so => 381
	i64 u0xde110ae80fa7c2e2, ; 997: System.Xml.XDocument.dll => 158
	i64 u0xde4726fcdf63a198, ; 998: Xamarin.AndroidX.Transition => 295
	i64 u0xde572c2b2fb32f93, ; 999: lib_System.Threading.Tasks.Extensions.dll.so => 142
	i64 u0xde8769ebda7d8647, ; 1000: hr/Microsoft.Maui.Controls.resources.dll => 360
	i64 u0xdee075f3477ef6be, ; 1001: Xamarin.AndroidX.ExifInterface.dll => 262
	i64 u0xdf4b773de8fb1540, ; 1002: System.Net.dll => 82
	i64 u0xdfa254ebb4346068, ; 1003: System.Net.Ping => 70
	i64 u0xe0142572c095a480, ; 1004: Xamarin.AndroidX.AppCompat.dll => 239
	i64 u0xe021eaa401792a05, ; 1005: System.Text.Encoding.dll => 136
	i64 u0xe02f89350ec78051, ; 1006: Xamarin.AndroidX.CoordinatorLayout.dll => 251
	i64 u0xe0496b9d65ef5474, ; 1007: Xamarin.Android.Glide.DiskLruCache.dll => 232
	i64 u0xe10b760bb1462e7a, ; 1008: lib_System.Security.Cryptography.Primitives.dll.so => 125
	i64 u0xe12b468777b00779, ; 1009: lib_Heron.MudCalendar.dll.so => 179
	i64 u0xe192a588d4410686, ; 1010: lib_System.IO.Pipelines.dll.so => 54
	i64 u0xe1a08bd3fa539e0d, ; 1011: System.Runtime.Loader => 110
	i64 u0xe1a77eb8831f7741, ; 1012: System.Security.SecureString.dll => 130
	i64 u0xe1b52f9f816c70ef, ; 1013: System.Private.Xml.Linq.dll => 88
	i64 u0xe1e199c8ab02e356, ; 1014: System.Data.DataSetExtensions.dll => 23
	i64 u0xe1ecfdb7fff86067, ; 1015: System.Net.Security.dll => 74
	i64 u0xe2252a80fe853de4, ; 1016: lib_System.Security.Principal.dll.so => 129
	i64 u0xe22fa4c9c645db62, ; 1017: System.Diagnostics.TextWriterTraceListener.dll => 31
	i64 u0xe2420585aeceb728, ; 1018: System.Net.Requests.dll => 73
	i64 u0xe26692647e6bcb62, ; 1019: Xamarin.AndroidX.Lifecycle.Runtime.Ktx => 274
	i64 u0xe27532f50ce5b0b1, ; 1020: Microsoft.Extensions.Localization.dll => 208
	i64 u0xe29b73bc11392966, ; 1021: lib-id-Microsoft.Maui.Controls.resources.dll.so => 362
	i64 u0xe2ad448dee50fbdf, ; 1022: System.Xml.Serialization => 157
	i64 u0xe2d920f978f5d85c, ; 1023: System.Data.DataSetExtensions => 23
	i64 u0xe2e426c7714fa0bc, ; 1024: Microsoft.Win32.Primitives.dll => 4
	i64 u0xe31089e70e4e84ee, ; 1025: Microsoft.AspNetCore.Components.WebView.Maui => 186
	i64 u0xe332bacb3eb4a806, ; 1026: Mono.Android.Export.dll => 169
	i64 u0xe3811d68d4fe8463, ; 1027: pt-BR/Microsoft.Maui.Controls.resources.dll => 370
	i64 u0xe3b7cbae5ad66c75, ; 1028: lib_System.Security.Cryptography.Encoding.dll.so => 123
	i64 u0xe3d510223aa22913, ; 1029: da/Heron.MudCalendar.resources.dll => 321
	i64 u0xe4292b48f3224d5b, ; 1030: lib_Xamarin.AndroidX.Core.ViewTree.dll.so => 254
	i64 u0xe494f7ced4ecd10a, ; 1031: hu/Microsoft.Maui.Controls.resources.dll => 361
	i64 u0xe4a9b1e40d1e8917, ; 1032: lib-fi-Microsoft.Maui.Controls.resources.dll.so => 356
	i64 u0xe4f74a0b5bf9703f, ; 1033: System.Runtime.Serialization.Primitives => 114
	i64 u0xe504154b5afe4c53, ; 1034: ro/Heron.MudCalendar.resources.dll => 341
	i64 u0xe5434e8a119ceb69, ; 1035: lib_Mono.Android.dll.so => 171
	i64 u0xe55703b9ce5c038a, ; 1036: System.Diagnostics.Tools => 32
	i64 u0xe57013c8afc270b5, ; 1037: Microsoft.VisualBasic => 3
	i64 u0xe62913cc36bc07ec, ; 1038: System.Xml.dll => 163
	i64 u0xe776983030689faa, ; 1039: bg/Heron.MudCalendar.resources.dll => 319
	i64 u0xe7bea09c4900a191, ; 1040: Xamarin.AndroidX.VectorDrawable.dll => 296
	i64 u0xe7e03cc18dcdeb49, ; 1041: lib_System.Diagnostics.StackTrace.dll.so => 30
	i64 u0xe7e147ff99a7a380, ; 1042: lib_System.Configuration.dll.so => 19
	i64 u0xe86b0df4ba9e5db8, ; 1043: lib_Xamarin.AndroidX.Lifecycle.Runtime.Android.dll.so => 273
	i64 u0xe896622fe0902957, ; 1044: System.Reflection.Emit.dll => 93
	i64 u0xe89a2a9ef110899b, ; 1045: System.Drawing.dll => 36
	i64 u0xe8c5f8c100b5934b, ; 1046: Microsoft.Win32.Registry => 5
	i64 u0xe957c3976986ab72, ; 1047: lib_Xamarin.AndroidX.Window.Extensions.Core.Core.dll.so => 302
	i64 u0xe9772100456fb4b4, ; 1048: Microsoft.AspNetCore.Components.dll => 182
	i64 u0xe98163eb702ae5c5, ; 1049: Xamarin.AndroidX.Arch.Core.Runtime => 242
	i64 u0xe994f23ba4c143e5, ; 1050: Xamarin.KotlinX.Coroutines.Android => 314
	i64 u0xe9b9c8c0458fd92a, ; 1051: System.Windows => 154
	i64 u0xe9d166d87a7f2bdb, ; 1052: lib_Xamarin.AndroidX.Startup.StartupRuntime.dll.so => 292
	i64 u0xea154e342c6ac70f, ; 1053: Microsoft.Extensions.FileProviders.Embedded.dll => 205
	i64 u0xea5a4efc2ad81d1b, ; 1054: Xamarin.Google.ErrorProne.Annotations => 306
	i64 u0xeb2313fe9d65b785, ; 1055: Xamarin.AndroidX.ConstraintLayout.dll => 249
	i64 u0xebc3656fbc890b71, ; 1056: sv/Heron.MudCalendar.resources => 345
	i64 u0xec16de2176239660, ; 1057: nl/Heron.MudCalendar.resources => 338
	i64 u0xec8abb68d340aac6, ; 1058: Microsoft.AspNetCore.Authorization => 181
	i64 u0xed19c616b3fcb7eb, ; 1059: Xamarin.AndroidX.VersionedParcelable.dll => 298
	i64 u0xedc4817167106c23, ; 1060: System.Net.Sockets.dll => 76
	i64 u0xedc632067fb20ff3, ; 1061: System.Memory.dll => 63
	i64 u0xedc8e4ca71a02a8b, ; 1062: Xamarin.AndroidX.Navigation.Runtime.dll => 283
	i64 u0xee25c2570ce19192, ; 1063: lib_Microsoft.Extensions.Localization.Abstractions.dll.so => 209
	i64 u0xee81f5b3f1c4f83b, ; 1064: System.Threading.ThreadPool => 146
	i64 u0xeeb7ebb80150501b, ; 1065: lib_Xamarin.AndroidX.Collection.Jvm.dll.so => 246
	i64 u0xeefc635595ef57f0, ; 1066: System.Security.Cryptography.Cng => 121
	i64 u0xef03b1b5a04e9709, ; 1067: System.Text.Encoding.CodePages.dll => 134
	i64 u0xef602c523fe2e87a, ; 1068: lib_Xamarin.Google.Guava.ListenableFuture.dll.so => 308
	i64 u0xef72742e1bcca27a, ; 1069: Microsoft.Maui.Essentials.dll => 219
	i64 u0xef835bd0a13610c7, ; 1070: lib-cs-Heron.MudCalendar.resources.dll.so => 320
	i64 u0xefd1e0c4e5c9b371, ; 1071: System.Resources.ResourceManager.dll => 100
	i64 u0xefe8f8d5ed3c72ea, ; 1072: System.Formats.Tar.dll => 39
	i64 u0xefec0b7fdc57ec42, ; 1073: Xamarin.AndroidX.Activity => 234
	i64 u0xf00c29406ea45e19, ; 1074: es/Microsoft.Maui.Controls.resources.dll => 355
	i64 u0xf07b66249e3bf2e4, ; 1075: lib_Blazorise.Bootstrap5.dll.so => 175
	i64 u0xf09e47b6ae914f6e, ; 1076: System.Net.NameResolution => 68
	i64 u0xf0ac2b489fed2e35, ; 1077: lib_System.Diagnostics.Debug.dll.so => 26
	i64 u0xf0bb49dadd3a1fe1, ; 1078: lib_System.Net.ServicePoint.dll.so => 75
	i64 u0xf0de2537ee19c6ca, ; 1079: lib_System.Net.WebHeaderCollection.dll.so => 78
	i64 u0xf1138779fa181c68, ; 1080: lib_Xamarin.AndroidX.Lifecycle.Runtime.dll.so => 272
	i64 u0xf11b621fc87b983f, ; 1081: Microsoft.Maui.Controls.Xaml.dll => 217
	i64 u0xf161f4f3c3b7e62c, ; 1082: System.Data => 24
	i64 u0xf16eb650d5a464bc, ; 1083: System.ValueTuple => 151
	i64 u0xf1c4b4005493d871, ; 1084: System.Formats.Asn1.dll => 38
	i64 u0xf238bd79489d3a96, ; 1085: lib-nl-Microsoft.Maui.Controls.resources.dll.so => 368
	i64 u0xf2feea356ba760af, ; 1086: Xamarin.AndroidX.Arch.Core.Runtime.dll => 242
	i64 u0xf300e085f8acd238, ; 1087: lib_System.ServiceProcess.dll.so => 133
	i64 u0xf34e52b26e7e059d, ; 1088: System.Runtime.CompilerServices.VisualC.dll => 103
	i64 u0xf37221fda4ef8830, ; 1089: lib_Xamarin.Google.Android.Material.dll.so => 303
	i64 u0xf3ad9b8fb3eefd12, ; 1090: lib_System.IO.UnmanagedMemoryStream.dll.so => 57
	i64 u0xf3ddfe05336abf29, ; 1091: System => 164
	i64 u0xf408654b2a135055, ; 1092: System.Reflection.Emit.ILGeneration.dll => 91
	i64 u0xf4103170a1de5bd0, ; 1093: System.Linq.Queryable.dll => 61
	i64 u0xf42d20c23173d77c, ; 1094: lib_System.ServiceModel.Web.dll.so => 132
	i64 u0xf4c1dd70a5496a17, ; 1095: System.IO.Compression => 46
	i64 u0xf4ecf4b9afc64781, ; 1096: System.ServiceProcess.dll => 133
	i64 u0xf4eeeaa566e9b970, ; 1097: lib_Xamarin.AndroidX.CustomView.PoolingContainer.dll.so => 257
	i64 u0xf518f63ead11fcd1, ; 1098: System.Threading.Tasks => 144
	i64 u0xf5fc7602fe27b333, ; 1099: System.Net.WebHeaderCollection => 78
	i64 u0xf6077741019d7428, ; 1100: Xamarin.AndroidX.CoordinatorLayout => 251
	i64 u0xf6742cbf457c450b, ; 1101: Xamarin.AndroidX.Lifecycle.Runtime.Android.dll => 273
	i64 u0xf6b588a599f582a5, ; 1102: lib_PSC.Blazor.Components.MarkdownEditor.dll.so => 223
	i64 u0xf6de7fa3776f8927, ; 1103: lib_Microsoft.Extensions.Configuration.Json.dll.so => 199
	i64 u0xf70c0a7bf8ccf5af, ; 1104: System.Web => 153
	i64 u0xf77b20923f07c667, ; 1105: de/Microsoft.Maui.Controls.resources.dll => 353
	i64 u0xf7e2cac4c45067b3, ; 1106: lib_System.Numerics.Vectors.dll.so => 83
	i64 u0xf7e74930e0e3d214, ; 1107: zh-HK/Microsoft.Maui.Controls.resources.dll => 380
	i64 u0xf84773b5c81e3cef, ; 1108: lib-uk-Microsoft.Maui.Controls.resources.dll.so => 378
	i64 u0xf8aac5ea82de1348, ; 1109: System.Linq.Queryable => 61
	i64 u0xf8b77539b362d3ba, ; 1110: lib_System.Reflection.Primitives.dll.so => 96
	i64 u0xf8e045dc345b2ea3, ; 1111: lib_Xamarin.AndroidX.RecyclerView.dll.so => 286
	i64 u0xf915dc29808193a1, ; 1112: System.Web.HttpUtility.dll => 152
	i64 u0xf96c777a2a0686f4, ; 1113: hi/Microsoft.Maui.Controls.resources.dll => 359
	i64 u0xf9be54c8bcf8ff3b, ; 1114: System.Security.AccessControl.dll => 118
	i64 u0xf9e12831847a6e14, ; 1115: lib-fa-Heron.MudCalendar.resources.dll.so => 326
	i64 u0xf9eec5bb3a6aedc6, ; 1116: Microsoft.Extensions.Options => 213
	i64 u0xfa0e82300e67f913, ; 1117: lib_System.AppContext.dll.so => 6
	i64 u0xfa16a911a6d79b7f, ; 1118: lib_MudBlazor.dll.so => 221
	i64 u0xfa2fdb27e8a2c8e8, ; 1119: System.ComponentModel.EventBasedAsync => 15
	i64 u0xfa3f278f288b0e84, ; 1120: lib_System.Net.Security.dll.so => 74
	i64 u0xfa504dfa0f097d72, ; 1121: Microsoft.Extensions.FileProviders.Abstractions.dll => 203
	i64 u0xfa5ed7226d978949, ; 1122: lib-ar-Microsoft.Maui.Controls.resources.dll.so => 349
	i64 u0xfa645d91e9fc4cba, ; 1123: System.Threading.Thread => 145
	i64 u0xfad4d2c770e827f9, ; 1124: lib_System.IO.IsolatedStorage.dll.so => 52
	i64 u0xfb022853d73b7fa5, ; 1125: lib_SQLitePCLRaw.batteries_v2.dll.so => 225
	i64 u0xfb06dd2338e6f7c4, ; 1126: System.Net.Ping.dll => 70
	i64 u0xfb087abe5365e3b7, ; 1127: lib_System.Data.DataSetExtensions.dll.so => 23
	i64 u0xfb846e949baff5ea, ; 1128: System.Xml.Serialization.dll => 157
	i64 u0xfbad3e4ce4b98145, ; 1129: System.Security.Cryptography.X509Certificates => 126
	i64 u0xfbf0a31c9fc34bc4, ; 1130: lib_System.Net.Http.dll.so => 65
	i64 u0xfc6b7527cc280b3f, ; 1131: lib_System.Runtime.Serialization.Formatters.dll.so => 112
	i64 u0xfc719aec26adf9d9, ; 1132: Xamarin.AndroidX.Navigation.Fragment.dll => 282
	i64 u0xfc82690c2fe2735c, ; 1133: Xamarin.AndroidX.Lifecycle.Process.dll => 271
	i64 u0xfc93fc307d279893, ; 1134: System.IO.Pipes.AccessControl.dll => 55
	i64 u0xfcd302092ada6328, ; 1135: System.IO.MemoryMappedFiles.dll => 53
	i64 u0xfd22f00870e40ae0, ; 1136: lib_Xamarin.AndroidX.DrawerLayout.dll.so => 258
	i64 u0xfd2e866c678cac90, ; 1137: lib_Microsoft.AspNetCore.Components.WebView.Maui.dll.so => 186
	i64 u0xfd49b3c1a76e2748, ; 1138: System.Runtime.InteropServices.RuntimeInformation => 107
	i64 u0xfd536c702f64dc47, ; 1139: System.Text.Encoding.Extensions => 135
	i64 u0xfd583f7657b6a1cb, ; 1140: Xamarin.AndroidX.Fragment => 263
	i64 u0xfd8dd91a2c26bd5d, ; 1141: Xamarin.AndroidX.Lifecycle.Runtime => 272
	i64 u0xfda36abccf05cf5c, ; 1142: System.Net.WebSockets.Client => 80
	i64 u0xfddbe9695626a7f5, ; 1143: Xamarin.AndroidX.Lifecycle.Common => 266
	i64 u0xfe9856c3af9365ab, ; 1144: lib_Microsoft.Extensions.Configuration.FileExtensions.dll.so => 198
	i64 u0xfeae9952cf03b8cb, ; 1145: tr/Microsoft.Maui.Controls.resources => 377
	i64 u0xfebe1950717515f9, ; 1146: Xamarin.AndroidX.Lifecycle.LiveData.Core.Ktx.dll => 270
	i64 u0xff14f29738f71593, ; 1147: Blazorise.Icons.FontAwesome.dll => 176
	i64 u0xff270a55858bac8d, ; 1148: System.Security.Principal => 129
	i64 u0xff45dbf3a61634d6, ; 1149: lib-ko-Heron.MudCalendar.resources.dll.so => 334
	i64 u0xff9b54613e0d2cc8, ; 1150: System.Net.Http.Json => 64
	i64 u0xffdb7a971be4ec73 ; 1151: System.ValueTuple.dll => 151
], align 8

@assembly_image_cache_indices = dso_local local_unnamed_addr constant [1152 x i32] [
	i32 42, i32 315, i32 293, i32 13, i32 283, i32 105, i32 194, i32 170,
	i32 48, i32 239, i32 7, i32 228, i32 86, i32 373, i32 351, i32 379,
	i32 259, i32 347, i32 71, i32 286, i32 188, i32 12, i32 218, i32 102,
	i32 188, i32 380, i32 155, i32 19, i32 264, i32 246, i32 182, i32 160,
	i32 261, i32 174, i32 296, i32 166, i32 373, i32 10, i32 212, i32 297,
	i32 96, i32 257, i32 258, i32 13, i32 213, i32 10, i32 127, i32 95,
	i32 193, i32 139, i32 39, i32 374, i32 318, i32 345, i32 324, i32 176,
	i32 299, i32 370, i32 171, i32 233, i32 5, i32 219, i32 67, i32 290,
	i32 130, i32 289, i32 260, i32 68, i32 247, i32 66, i32 57, i32 256,
	i32 52, i32 43, i32 125, i32 67, i32 81, i32 274, i32 157, i32 92,
	i32 99, i32 286, i32 140, i32 321, i32 150, i32 243, i32 357, i32 161,
	i32 168, i32 358, i32 173, i32 179, i32 201, i32 81, i32 310, i32 247,
	i32 4, i32 5, i32 51, i32 101, i32 202, i32 338, i32 56, i32 120,
	i32 98, i32 167, i32 118, i32 315, i32 21, i32 361, i32 319, i32 137,
	i32 97, i32 318, i32 77, i32 367, i32 222, i32 292, i32 119, i32 8,
	i32 164, i32 376, i32 70, i32 232, i32 183, i32 275, i32 287, i32 206,
	i32 170, i32 144, i32 40, i32 290, i32 47, i32 30, i32 342, i32 284,
	i32 365, i32 143, i32 213, i32 162, i32 28, i32 84, i32 294, i32 77,
	i32 43, i32 29, i32 42, i32 103, i32 117, i32 237, i32 45, i32 91,
	i32 376, i32 56, i32 147, i32 145, i32 189, i32 100, i32 49, i32 331,
	i32 20, i32 252, i32 222, i32 114, i32 174, i32 230, i32 357, i32 305,
	i32 225, i32 348, i32 311, i32 214, i32 94, i32 58, i32 362, i32 360,
	i32 81, i32 305, i32 168, i32 26, i32 224, i32 71, i32 285, i32 179,
	i32 262, i32 378, i32 69, i32 33, i32 325, i32 0, i32 342, i32 356,
	i32 14, i32 138, i32 38, i32 382, i32 207, i32 248, i32 341, i32 369,
	i32 134, i32 92, i32 88, i32 148, i32 375, i32 24, i32 229, i32 57,
	i32 51, i32 354, i32 215, i32 29, i32 156, i32 177, i32 34, i32 163,
	i32 193, i32 263, i32 52, i32 205, i32 383, i32 301, i32 90, i32 307,
	i32 244, i32 35, i32 357, i32 156, i32 344, i32 207, i32 9, i32 355,
	i32 177, i32 76, i32 55, i32 204, i32 218, i32 351, i32 216, i32 13,
	i32 300, i32 195, i32 241, i32 109, i32 278, i32 328, i32 32, i32 347,
	i32 104, i32 84, i32 326, i32 92, i32 53, i32 96, i32 309, i32 58,
	i32 9, i32 102, i32 256, i32 68, i32 299, i32 350, i32 332, i32 203,
	i32 125, i32 287, i32 116, i32 323, i32 135, i32 329, i32 215, i32 126,
	i32 106, i32 311, i32 131, i32 243, i32 308, i32 146, i32 155, i32 264,
	i32 222, i32 252, i32 225, i32 198, i32 259, i32 287, i32 97, i32 24,
	i32 185, i32 291, i32 142, i32 224, i32 281, i32 3, i32 334, i32 166,
	i32 240, i32 208, i32 100, i32 160, i32 99, i32 254, i32 25, i32 223,
	i32 93, i32 167, i32 171, i32 235, i32 3, i32 369, i32 261, i32 1,
	i32 114, i32 311, i32 190, i32 264, i32 271, i32 332, i32 33, i32 6,
	i32 202, i32 175, i32 373, i32 155, i32 348, i32 371, i32 53, i32 85,
	i32 209, i32 298, i32 284, i32 44, i32 270, i32 104, i32 47, i32 337,
	i32 229, i32 343, i32 64, i32 346, i32 191, i32 280, i32 69, i32 180,
	i32 331, i32 80, i32 59, i32 89, i32 153, i32 241, i32 133, i32 110,
	i32 363, i32 280, i32 215, i32 285, i32 170, i32 134, i32 348, i32 139,
	i32 40, i32 350, i32 227, i32 197, i32 216, i32 60, i32 197, i32 277,
	i32 79, i32 25, i32 36, i32 346, i32 99, i32 274, i32 71, i32 22,
	i32 252, i32 220, i32 330, i32 374, i32 121, i32 69, i32 107, i32 380,
	i32 119, i32 117, i32 266, i32 335, i32 267, i32 11, i32 2, i32 124,
	i32 115, i32 141, i32 41, i32 221, i32 87, i32 236, i32 226, i32 172,
	i32 27, i32 147, i32 197, i32 364, i32 200, i32 306, i32 235, i32 1,
	i32 237, i32 319, i32 44, i32 251, i32 148, i32 339, i32 18, i32 86,
	i32 352, i32 41, i32 270, i32 245, i32 275, i32 94, i32 210, i32 28,
	i32 41, i32 78, i32 186, i32 260, i32 248, i32 143, i32 108, i32 246,
	i32 11, i32 105, i32 137, i32 16, i32 122, i32 66, i32 156, i32 22,
	i32 227, i32 354, i32 317, i32 102, i32 200, i32 316, i32 63, i32 58,
	i32 217, i32 353, i32 110, i32 172, i32 314, i32 9, i32 303, i32 120,
	i32 98, i32 105, i32 332, i32 278, i32 216, i32 111, i32 238, i32 49,
	i32 20, i32 277, i32 255, i32 72, i32 250, i32 154, i32 39, i32 352,
	i32 187, i32 339, i32 35, i32 312, i32 329, i32 38, i32 358, i32 227,
	i32 302, i32 108, i32 367, i32 21, i32 330, i32 341, i32 309, i32 208,
	i32 336, i32 276, i32 220, i32 15, i32 214, i32 79, i32 79, i32 255,
	i32 214, i32 282, i32 289, i32 151, i32 345, i32 21, i32 320, i32 322,
	i32 218, i32 351, i32 50, i32 51, i32 340, i32 377, i32 367, i32 94,
	i32 231, i32 363, i32 16, i32 254, i32 123, i32 360, i32 324, i32 159,
	i32 45, i32 306, i32 178, i32 116, i32 63, i32 192, i32 165, i32 195,
	i32 14, i32 288, i32 327, i32 111, i32 238, i32 336, i32 60, i32 313,
	i32 199, i32 121, i32 366, i32 2, i32 376, i32 338, i32 263, i32 325,
	i32 276, i32 333, i32 180, i32 176, i32 312, i32 310, i32 185, i32 276,
	i32 6, i32 245, i32 356, i32 259, i32 188, i32 17, i32 374, i32 353,
	i32 77, i32 249, i32 187, i32 131, i32 309, i32 331, i32 366, i32 183,
	i32 83, i32 212, i32 12, i32 34, i32 119, i32 317, i32 271, i32 342,
	i32 261, i32 85, i32 230, i32 18, i32 299, i32 196, i32 269, i32 72,
	i32 95, i32 228, i32 184, i32 164, i32 265, i32 329, i32 209, i32 323,
	i32 82, i32 382, i32 343, i32 239, i32 244, i32 313, i32 153, i32 36,
	i32 150, i32 378, i32 381, i32 204, i32 325, i32 143, i32 56, i32 113,
	i32 191, i32 245, i32 296, i32 295, i32 343, i32 37, i32 382, i32 195,
	i32 115, i32 207, i32 237, i32 14, i32 231, i32 323, i32 190, i32 145,
	i32 43, i32 219, i32 235, i32 98, i32 316, i32 167, i32 333, i32 16,
	i32 48, i32 107, i32 180, i32 97, i32 193, i32 280, i32 336, i32 27,
	i32 128, i32 29, i32 358, i32 203, i32 289, i32 128, i32 44, i32 255,
	i32 192, i32 260, i32 148, i32 8, i32 281, i32 359, i32 372, i32 226,
	i32 371, i32 132, i32 370, i32 42, i32 317, i32 226, i32 340, i32 33,
	i32 383, i32 46, i32 142, i32 277, i32 217, i32 337, i32 268, i32 256,
	i32 199, i32 229, i32 62, i32 132, i32 350, i32 48, i32 159, i32 242,
	i32 268, i32 231, i32 266, i32 366, i32 295, i32 46, i32 163, i32 265,
	i32 221, i32 174, i32 355, i32 262, i32 362, i32 220, i32 18, i32 8,
	i32 178, i32 253, i32 124, i32 59, i32 140, i32 283, i32 365, i32 272,
	i32 304, i32 301, i32 149, i32 141, i32 315, i32 312, i32 126, i32 314,
	i32 159, i32 161, i32 257, i32 322, i32 234, i32 196, i32 328, i32 368,
	i32 26, i32 281, i32 269, i32 206, i32 82, i32 301, i32 127, i32 305,
	i32 101, i32 147, i32 303, i32 284, i32 54, i32 161, i32 166, i32 224,
	i32 131, i32 205, i32 37, i32 297, i32 365, i32 321, i32 183, i32 22,
	i32 112, i32 90, i32 50, i32 346, i32 60, i32 122, i32 83, i32 127,
	i32 162, i32 304, i32 165, i32 288, i32 290, i32 258, i32 324, i32 230,
	i32 344, i32 273, i32 4, i32 267, i32 361, i32 169, i32 2, i32 206,
	i32 278, i32 340, i32 116, i32 236, i32 19, i32 320, i32 211, i32 89,
	i32 65, i32 0, i32 30, i32 201, i32 223, i32 354, i32 322, i32 250,
	i32 59, i32 111, i32 269, i32 32, i32 327, i32 128, i32 158, i32 372,
	i32 248, i32 139, i32 368, i32 152, i32 175, i32 17, i32 247, i32 233,
	i32 75, i32 74, i32 15, i32 168, i32 85, i32 313, i32 192, i32 124,
	i32 347, i32 268, i32 279, i32 249, i32 375, i32 275, i32 34, i32 335,
	i32 335, i32 182, i32 118, i32 138, i32 122, i32 106, i32 352, i32 297,
	i32 244, i32 359, i32 349, i32 54, i32 47, i32 28, i32 144, i32 211,
	i32 146, i32 35, i32 375, i32 172, i32 302, i32 75, i32 160, i32 1,
	i32 333, i32 291, i32 337, i32 371, i32 364, i32 158, i32 12, i32 154,
	i32 185, i32 150, i32 76, i32 103, i32 112, i32 228, i32 241, i32 187,
	i32 181, i32 65, i32 66, i32 300, i32 45, i32 243, i32 109, i32 7,
	i32 240, i32 55, i32 236, i32 64, i32 349, i32 253, i32 20, i32 109,
	i32 101, i32 62, i32 141, i32 189, i32 181, i32 234, i32 7, i32 364,
	i32 169, i32 50, i32 300, i32 339, i32 115, i32 202, i32 140, i32 173,
	i32 178, i32 328, i32 165, i32 80, i32 113, i32 189, i32 279, i32 194,
	i32 17, i32 73, i32 282, i32 89, i32 232, i32 87, i32 120, i32 294,
	i32 326, i32 198, i32 238, i32 135, i32 152, i32 106, i32 11, i32 90,
	i32 330, i32 327, i32 31, i32 184, i32 194, i32 377, i32 136, i32 173,
	i32 369, i32 307, i32 372, i32 292, i32 191, i32 233, i32 40, i32 383,
	i32 291, i32 138, i32 316, i32 318, i32 334, i32 25, i32 381, i32 73,
	i32 265, i32 293, i32 27, i32 67, i32 88, i32 95, i32 113, i32 31,
	i32 104, i32 267, i32 37, i32 72, i32 0, i32 184, i32 308, i32 108,
	i32 123, i32 240, i32 87, i32 210, i32 86, i32 363, i32 93, i32 190,
	i32 201, i32 204, i32 129, i32 279, i32 294, i32 212, i32 288, i32 253,
	i32 293, i32 250, i32 307, i32 304, i32 196, i32 162, i32 130, i32 211,
	i32 298, i32 285, i32 177, i32 200, i32 10, i32 49, i32 379, i32 344,
	i32 91, i32 379, i32 149, i32 62, i32 136, i32 149, i32 61, i32 210,
	i32 117, i32 137, i32 310, i32 84, i32 381, i32 158, i32 295, i32 142,
	i32 360, i32 262, i32 82, i32 70, i32 239, i32 136, i32 251, i32 232,
	i32 125, i32 179, i32 54, i32 110, i32 130, i32 88, i32 23, i32 74,
	i32 129, i32 31, i32 73, i32 274, i32 208, i32 362, i32 157, i32 23,
	i32 4, i32 186, i32 169, i32 370, i32 123, i32 321, i32 254, i32 361,
	i32 356, i32 114, i32 341, i32 171, i32 32, i32 3, i32 163, i32 319,
	i32 296, i32 30, i32 19, i32 273, i32 93, i32 36, i32 5, i32 302,
	i32 182, i32 242, i32 314, i32 154, i32 292, i32 205, i32 306, i32 249,
	i32 345, i32 338, i32 181, i32 298, i32 76, i32 63, i32 283, i32 209,
	i32 146, i32 246, i32 121, i32 134, i32 308, i32 219, i32 320, i32 100,
	i32 39, i32 234, i32 355, i32 175, i32 68, i32 26, i32 75, i32 78,
	i32 272, i32 217, i32 24, i32 151, i32 38, i32 368, i32 242, i32 133,
	i32 103, i32 303, i32 57, i32 164, i32 91, i32 61, i32 132, i32 46,
	i32 133, i32 257, i32 144, i32 78, i32 251, i32 273, i32 223, i32 199,
	i32 153, i32 353, i32 83, i32 380, i32 378, i32 61, i32 96, i32 286,
	i32 152, i32 359, i32 118, i32 326, i32 213, i32 6, i32 221, i32 15,
	i32 74, i32 203, i32 349, i32 145, i32 52, i32 225, i32 70, i32 23,
	i32 157, i32 126, i32 65, i32 112, i32 282, i32 271, i32 55, i32 53,
	i32 258, i32 186, i32 107, i32 135, i32 263, i32 272, i32 80, i32 266,
	i32 198, i32 377, i32 270, i32 176, i32 129, i32 334, i32 64, i32 151
], align 4

@marshal_methods_number_of_classes = dso_local local_unnamed_addr constant i32 0, align 4

@marshal_methods_class_cache = dso_local local_unnamed_addr global [0 x %struct.MarshalMethodsManagedClass] zeroinitializer, align 8

; Names of classes in which marshal methods reside
@mm_class_names = dso_local local_unnamed_addr constant [0 x ptr] zeroinitializer, align 8

@mm_method_names = dso_local local_unnamed_addr constant [1 x %struct.MarshalMethodName] [
	%struct.MarshalMethodName {
		i64 u0x0000000000000000, ; name: 
		ptr @.MarshalMethodName.0_name; char* name
	} ; 0
], align 8

; get_function_pointer (uint32_t mono_image_index, uint32_t class_index, uint32_t method_token, void*& target_ptr)
@get_function_pointer = internal dso_local unnamed_addr global ptr null, align 8

; Functions

; Function attributes: memory(write, argmem: none, inaccessiblemem: none) "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" nofree norecurse nosync nounwind "stack-protector-buffer-size"="8" uwtable willreturn
define void @xamarin_app_init(ptr nocapture noundef readnone %env, ptr noundef %fn) local_unnamed_addr #0
{
	%fnIsNull = icmp eq ptr %fn, null
	br i1 %fnIsNull, label %1, label %2

1: ; preds = %0
	%putsResult = call noundef i32 @puts(ptr @.str.0)
	call void @abort()
	unreachable 

2: ; preds = %1, %0
	store ptr %fn, ptr @get_function_pointer, align 8, !tbaa !3
	ret void
}

; Strings
@.str.0 = private unnamed_addr constant [40 x i8] c"get_function_pointer MUST be specified\0A\00", align 1

;MarshalMethodName
@.MarshalMethodName.0_name = private unnamed_addr constant [1 x i8] c"\00", align 1

; External functions

; Function attributes: "no-trapping-math"="true" noreturn nounwind "stack-protector-buffer-size"="8"
declare void @abort() local_unnamed_addr #2

; Function attributes: nofree nounwind
declare noundef i32 @puts(ptr noundef) local_unnamed_addr #1
attributes #0 = { memory(write, argmem: none, inaccessiblemem: none) "min-legal-vector-width"="0" mustprogress "no-trapping-math"="true" nofree norecurse nosync nounwind "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fix-cortex-a53-835769,+neon,+outline-atomics,+v8a" uwtable willreturn }
attributes #1 = { nofree nounwind }
attributes #2 = { "no-trapping-math"="true" noreturn nounwind "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fix-cortex-a53-835769,+neon,+outline-atomics,+v8a" }

; Metadata
!llvm.module.flags = !{!0, !1, !7, !8, !9, !10}
!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 7, !"PIC Level", i32 2}
!llvm.ident = !{!2}
!2 = !{!".NET for Android remotes/origin/release/9.0.1xx @ 1dcfb6f8779c33b6f768c996495cb90ecd729329"}
!3 = !{!4, !4, i64 0}
!4 = !{!"any pointer", !5, i64 0}
!5 = !{!"omnipotent char", !6, i64 0}
!6 = !{!"Simple C++ TBAA"}
!7 = !{i32 1, !"branch-target-enforcement", i32 0}
!8 = !{i32 1, !"sign-return-address", i32 0}
!9 = !{i32 1, !"sign-return-address-all", i32 0}
!10 = !{i32 1, !"sign-return-address-with-bkey", i32 0}
