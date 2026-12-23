Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797991611;
	b=OYE3NTTc/s4P6202yk51OgvxEi42YSNzj2qVKx7eL8qK455OuoycitHcjqEZJDc6ai3q
	 H5rZZUJRbbuVxqbKhLzt9iEn95ehi2iK5oGobTwup2agm1ZGFVaonjKG0bQKAF3RIr3pp
	 CS1fa7RcY7GUpNDejgLFYbLLju8H1ecB4bt/B0teXTvgh1vcBpA5tr409gH4gQe8knzhS
	 z8JL6bxShlDfaGk24WNwkt5BoseQKAi4P+r2aC3/I/l6DEF6O1qZw3FEgWSn5Mnl0UlWr
	 4WLVTDBcFOmmK4K3Z6oPXUWSi4wnr8NMmECcFuXmeGKt/z3xz8TNEEoZS6cPrslIp5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991611;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-MTK;
	bh=HN5Gzl8ZRcmRqNfh1GMc71HTDgkcduzXIpqPoDfXwn8=;
	b=HEzHdZpXhVAgf0ZsWG4sEhM0OqKWmXnHcFAmCPawlefi1kebLBlgW9YzwU0n/eNqg9tU
	 +AcYcIPLsyTyGqSxERCLjgTW+OE+vi2t6rXrl2okbEPwZHBbPV5ou8IBJL6HEfWCkN9HX
	 dKzxt88lKgSoIy83Efd1An/WQ0OV5Y2yswuC+Q3rrU6yXlzG2lKHlWNxZUs6WVCykPBVU
	 oYvi/DIhBz5Xc8AbLSnuwGlhknijOmbAyu6GQ+P8ZWXADB7euhkAxLEBuPG/7siw65NCl
	 WOwNwBg9PCC5AHU/OGdXfUCkcgoszAlB63AOeAd4Imn9Cz7VmRTv/e4iXBxWFdEwkiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=D95jhTm9;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=eUrq0EfT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB99606A31A;
	Wed, 23 Dec 2026 02:06:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AB99606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=D95jhTm9;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=eUrq0EfT
X-UUID: 7f69e25efe7511f1a7aecdb2598be72c-20261223
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=HN5Gzl8ZRcmRqNfh1GMc71HTDgkcduzXIpqPoDfXwn8=;
	b=D95jhTm9yzf5BvkoiPc3H7RRmheNN7VkmZT01SkuD7Kq2DjETjE+2LpkgI1djdkLqnrGs7LuM/25mIANRRnYvkoPkN8vE+ktJ2WsAfDJHWWJf6IHAhkoWDgJW/OhFm0n/b2z4QwDHSh0k7B2RvvmQ9lXgJZbefJB8M8v0s/WMes=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:f3262d25-5448-4631-8db5-629e5552fe08,IP:0,U
	RL:0,TC:0,Content:2,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:2
X-CID-META: VersionHash:d36851b,CLOUDID:3676c738-fd43-420b-8d3b-9ffa86b11dda,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|136|160|836|865|888|89
	8,TC:-5,Content:4|15|51|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,
	Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BR
	R:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 7f69e25efe7511f1a7aecdb2598be72c-20261223
Received: from mtkmbs13n1.mediatek.inc [(172.21.101.193)] by mailgw02.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1995938763; Wed, 23 Dec 2026 10:06:42 +0800
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 10:06:41 +0800
Received: from SI4PR04CU002.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 23 Dec 2026 10:06:41 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H6PDxxJ18LwYnZf85aFnG/isFd4fSKuZGBiQcN4U1mmtEeldyzSaflFXyZZZrwNHFNAPd8jfoZUt7P9/+YryZ3+iOwb1vky/OlAfgTA4enIHwpqbVq+5HaetS+aLDQrmWW3xqZra3gA+HBLFRo0p322bibiTvHXVGMYxtwAb8i44F7O/VbocCFfwnIixDV2Wgs7rYgvNqYXRfRcaYfiA/Dxnao8Xhm/zaDBKy/PWpIuscnIcucLzVAVbyXiC10RKchCws5rPlWKPAPbfNdIyWF/nMRbqJx/QJgL4IQrw9kGXkc8sXUW8IuCOJYTr5n2oCyLH5nuzT2eBvWFPz66sPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HN5Gzl8ZRcmRqNfh1GMc71HTDgkcduzXIpqPoDfXwn8=;
 b=TxfsSD4XlJ+fzOYnXy8gwMNAye9wfIOhWlcDT0ISnZFrmfcJqLGqufWS95EvoA3hvYYyef7pNRDzVRUXhP0Hq3o8V6hxe6RcRZMU20hx2MmBAqUsz8MXyUS8i7/Q2A8yGfjg6swzbJUrYAFdf7s0S7JIQuyikXjj/UnWPnESKrjf+/zdEuuaazKyB/TCFxp43AtDu4fYpzBC1Fxzd1nAo96vg+ESNSSX9Z1gswnpnj4KODWf96EpsmqhzACToroY67sS+yWTZz0btVWzErUhuzWuTkM+JGFY/w91biB8QQwVu2a0k65Ixx2OiTaAdldj4Ouj0qiwdV3Lx4zf9i43Ug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HN5Gzl8ZRcmRqNfh1GMc71HTDgkcduzXIpqPoDfXwn8=;
 b=eUrq0EfTJP+JqVId2LirUY35fa/Z/iMWO3NehXUKJc0/K5256RQ20lduVgw09q1baifpOoxB98X5P3hMJ7wQfGRL1heAwHgw0ke8TNH+4WxAS/sb0/uvttCsZJzvbRaxh5QGiEnY1JPlu+T1FFuou+o9cfNmCWBIWNyTR58qC84=
Received: from PSAPR03MB6396.apcprd03.prod.outlook.com (2603:1096:301:a3::12)
 by TY1PPFC8A6127C4.apcprd03.prod.outlook.com with HTTP via P2P; Wed, 23 Dec
 2026 02:06:38 +0000
Received: from PSAPR03MB6396.apcprd03.prod.outlook.com
 ([fe80::dba:9b76:9fde:3ab1]) by PSAPR03MB6396.apcprd03.prod.outlook.com
 ([fe80::dba:9b76:9fde:3ab1%6]) with mapi id 15.21.0709.015; Wed, 23 Dec 2026
 02:06:37 +0000
From: =?utf-8?B?S3lyaWUgV3UgKOWQtOaZlyk=?= <Kyrie.Wu@mediatek.com>
To: "sakari.ailus@linux.intel.com" <sakari.ailus@linux.intel.com>
CC: "nathan@kernel.org" <nathan@kernel.org>,
	=?utf-8?B?SG91bG9uZyBXZWkgKOmtj+WOmum+mSk=?= <houlong.wei@mediatek.com>,
	=?utf-8?B?WXVuZmVpIERvbmcgKOiRo+S6kemjnik=?= <Yunfei.Dong@mediatek.com>,
	=?utf-8?B?TWluZ2hzaXUgVHNhaSAo6JSh5piO5L+uKQ==?=
	<Minghsiu.Tsai@mediatek.com>, =?utf-8?B?WGlhb3lvbmcgTHUgKOWNouWwj+WLhyk=?=
	<Xiaoyong.Lu@mediatek.com>, "rongqianfeng@vivo.com" <rongqianfeng@vivo.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	=?utf-8?B?QW5kcmV3LUNUIENoZW4gKOmZs+aZuui/qik=?=
	<Andrew-CT.Chen@mediatek.com>, "linux-media@vger.kernel.org"
	<linux-media@vger.kernel.org>, =?utf-8?B?R2VvcmdlIFN1biAo5a2Z5p6XKQ==?=
	<George.Sun@mediatek.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "matthias.bgg@gmail.com"
	<matthias.bgg@gmail.com>, "justinstitt@google.com" <justinstitt@google.com>,
	"morbo@google.com" <morbo@google.com>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>,
	=?utf-8?B?VGlmZmFueSBMaW4gKOael+aFp+ePiik=?= <tiffany.lin@mediatek.com>,
	"michael.bommarito@gmail.com" <michael.bommarito@gmail.com>,
	"lihaoxiang@isrc.iscas.ac.cn" <lihaoxiang@isrc.iscas.ac.cn>,
	"mchehab@kernel.org" <mchehab@kernel.org>, "mehdi.djait@linux.intel.com"
	<mehdi.djait@linux.intel.com>, "laurent.pinchart@ideasonboard.com"
	<laurent.pinchart@ideasonboard.com>, "sebastian.fricke@collabora.com"
	<sebastian.fricke@collabora.com>, "ndesaulniers@google.com"
	<ndesaulniers@google.com>, "lgs201920130244@gmail.com"
	<lgs201920130244@gmail.com>, "llvm@lists.linux.dev" <llvm@lists.linux.dev>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "tzungbi@kernel.org"
	<tzungbi@kernel.org>, "nicolas.dufresne@collabora.com"
	<nicolas.dufresne@collabora.com>, "hverkuil+cisco@kernel.org"
	<hverkuil+cisco@kernel.org>, "linux-remoteproc@vger.kernel.org"
	<linux-remoteproc@vger.kernel.org>, "acourbot@chromium.org"
	<acourbot@chromium.org>
Subject: Re: [PATCH 30/34] media: mc: pin the request callback owner until
 release returns
Thread-Topic: [PATCH 30/34] media: mc: pin the request callback owner until
 release returns
Thread-Index: AQHdkGkWvxS6T37GmE+Qq8mCIDkRkbdnO8MAgAKn5QA=
Date: Wed, 23 Dec 2026 02:06:37 +0000
Message-ID: <c2d685021a2b798ced6e1104f7e7539e99788731.camel@mediatek.com>
References: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
	 <20261220100028.2627682-31-kyrie.wu@mediatek.com>
	 <ayjyVov7NffAv6wG@kekkonen.localdomain>
In-Reply-To: <ayjyVov7NffAv6wG@kekkonen.localdomain>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: PSAPR03MB6396:EE_|TY1PPFC8A6127C4:EE_
x-ms-publictraffictype: Email
client-request-id: 19939f16-29bd-456a-957f-2c8a78558dcf
request-id: 9a9ecfa1-dbe4-41d7-f982-08df60996093
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|7416014|376014|22082099003|18002099003|10067099003|261028144727099003|261021121427099003|261102130727099003|261026121527099003|261026140227099003|261022075727099003|261022105027099003|261021123027099003|261102123227099003|261009223027099003|4143699003|56012099006|11063799006;
x-microsoft-antispam-message-info: +C4T7YVOXT3D15Sqin+DAPsk+rKlr1Wm4CToUXb791abNLwa/hLYgo/ZIDZDmdyhPJTQY4Ulm204Lcqka/wSpfee/FKsciMq7qNEru7AVLd6umfA74qaD1BMZAi1nhjwEgy32urNKgLSZcqTaexa3GNDwlbwJ34SVBcC8PxR0oZfUHcWwa8aps2Ts7YC40QWgGlv5YbgoDSl6Xk+VB9tR6cECSlmYfnIqeVQzoQAyKfliZBnozRzZ7b/2vJXoebt03qwIb9CTsYc6+puebOLYkxKn0JIyOarpruas2GVSyJIIAMLm5NTOSy4m5ZJkDJMHl8Vn/UNg67LGwT0eF0qcXk6YeE0PxYGK8xs4kB6okgdzrLXh2GwrZ6cYR1TTLmo6TVxVWnHPASktWk2iACNr6Whlovwrn9Dtlm0ptjDUF5LapIzYBlgPg6SKuc1yVgiaLLp7UwSrJqItm9vJ2gPY4tNJG/mRkeP9PoI2+yURC2jaR5Wu8cbYFr9InbD4XVuMXYkeYwh7n6NQHAsDS97N4vK3ltDQeZz0JiS8L9vZqqOzysAGU0/bCn1NjS1JfhjmLM2d5eG9yg0AgdUZ6981Dl/T9nfRej5n1fHO0aqYy4v2ZDxpAG56pgxXJP0QIX7ddznpasqaDZhuorpLe/BpEyUo2RHeCFHxruRUmdy1Ok=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(22082099003)(18002099003)(10067099003)(261028144727099003)(261021121427099003)(261102130727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261102123227099003)(261009223027099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?eS9KRUhTNEVvSFYyQnhMM3FDZURPTFY0SVZnOWVSNUFwMnRGY2RYME9NUlM5?=
 =?utf-8?B?aGowSFBzeGZHTjV0WkxHVC9yTWhxa2pucDJOR0NwanFSdlFCT0s2eVlkc3JG?=
 =?utf-8?B?RmVkN1hiZ1lIbUlpcnpCSTBDUWtZbVNRZHlKM3grbGNYMlRhc2JublN0ZTFT?=
 =?utf-8?B?RmJ4bThRWW41YUVyU2RQTkxxRVlPS0JvOTJwR2h6ZlpUMVNzeVJEbUFuWVZN?=
 =?utf-8?B?bksrUUVpVlRJeGhwdFhRek8rSlkyQ2F6cTRkMUZvbGZWRkxzVEdib2hNMVdw?=
 =?utf-8?B?Y0ZRQklvaWJKOUdGL2NzNG9hcWVJb2dQY0N0QjloN0Q5NWRXTmJGMWxBcE5v?=
 =?utf-8?B?SVZHNXNOYVcrVG16WTN2STEzUWNWUHVBNE9Rb3ZlSEZzRnZYRS9ybHYxcGp1?=
 =?utf-8?B?cFpaNEhCZjBFdjAwR0NJK1FFcEcvWWdvb2tweW54V3pNK1ZvdFJFaXAxLzBV?=
 =?utf-8?B?eGM0SVkrWjBkYW56VlFSam9NSlloQ29EaU9IK1BTTGtFYVhZbDdNTUxEbVBp?=
 =?utf-8?B?RFFBTzlzMllHcDAwc0NOKzJaU2E0NWFoNHlqck5YTnZLT3o1RnphMjlGei9V?=
 =?utf-8?B?b3IveUZoSUtUNDlsZjlkT3gvalU2L0FrTlZnWXh2aU8xZktBdjVNbGlnU1Fo?=
 =?utf-8?B?eEY2QS9DcFlLYWZSVnVOREY1Yk5HbnlUeDVLQXN5dXhHWmpWV0ZSL2hHazgy?=
 =?utf-8?B?QkszM0VuK1JFN2lDOS9hUDZyQ0J1NEV1dnFWZzE5Sm05WTB0YVJjWEtMV2ow?=
 =?utf-8?B?T1hiOVZQcTRYNlJRZFBjaWJtVmc0WmxXUXM2TGUzRE0rcHgzTVIvcW1QaVRr?=
 =?utf-8?B?cnBDV2t6ZVR0bXJMUU1BMHU3SDROVUxZbzJjODdNUXRJVGl4Y29xdjZkcVB0?=
 =?utf-8?B?MllJNXBhMVk0QlMxQmZuQm5ZdERkZyt2WXVqUnkxVE9aNDZKQWpZWUt4eVF6?=
 =?utf-8?B?WjN0UVNFRm5BaC9CR2FUdisyNzhEZWpIalRHUVBSV01lRlhaMGp5WUgxUkYy?=
 =?utf-8?B?ekZHakx3OUY1T1ZvTTVXdHdEMHpxREptZ3g5WnUwTEhRcFlMa1ZQRk5GMmRB?=
 =?utf-8?B?bmZLRW93elhNYVdtVmZKdDRuMDlNdThReVgvcjE4R3c5MGlZclJOYUpUMnIv?=
 =?utf-8?B?TWxqam02bHNTSW9lNTZLd0FkdFFHem9PRjZ1S1drMU5kMU5rMHhRYWVBZ1du?=
 =?utf-8?B?NzhJT2lFVWt2azk1WlJnMG1NZWNIekFpa2h2K0tkeTdrTm44WDRqRzVxK2J2?=
 =?utf-8?B?YjRZQ21ZOXc5aHprZGdRV2lTUjgrZnczTCt4NzZYcXBSZjgwMUJpaHVhR2xi?=
 =?utf-8?B?TmdZRjZXd1B4NDdGWlFLN2p5WjhKYktnN1RkWlZDQTlmUkx2ZUZ0K2s5WjZ4?=
 =?utf-8?B?UnhnVEtXMFM3bmEwYStVVXNTdm5oQXdsOVdoVkltZmNEYWJzbDNrb0pUc3Yx?=
 =?utf-8?B?WVNrbitxRVlodm1oa3VmM1UzdThYdXExYVRIdUZsWmMwa1lITnhKaUNrb3FJ?=
 =?utf-8?B?U1VqZmwzWDhoc1dxYXdoN2NKYlNVOG5wVXJEeXJyRDNIZHpIcW54eTBsYVN3?=
 =?utf-8?B?RTM2NFFYQjVIVnpzeVVNaWNncmYwRzMwVWI0aFJTNUlGKzl5Q1JNQ1JjLzBu?=
 =?utf-8?B?clNKZElvUkRWRm96MjNrOUZXZEVrNkVaa0NDdSt6YTlXY1V0aUlWQjNUV0pF?=
 =?utf-8?B?MGsvYmxwQ0tSK2hraU1jVWpib2tuK3lBNWxTWUJkTVViNXk1a0Ryc2hFcS9w?=
 =?utf-8?B?RDMrTzBvWHB3MEFKUWplTStuY1dKQlQ0K0tjcFdJajBWUmtSU0RvMDBQT2U4?=
 =?utf-8?B?QkwvRWVEb1Y0c3F6RTRVZU1wZzlGN21sd0Y4bG5IazlFeFdDT0ZySmt2c2JC?=
 =?utf-8?B?Y1Foajgrc3hBay9SUnYxOHNydzVWcHEzOE1JeUFxMUtlMVBvWVVlMmY3V2Ra?=
 =?utf-8?B?VFhVcTcxZXpXVlZjSm5iRUxMVGw0NEtoZzd3Q0M0UnBRMmpLc204Tm1iRzFC?=
 =?utf-8?B?aW9vNWtyUU1adEloOGFzUVVwR2NVUzlHbFVQYTl1Z0huWXIyYUw0QW44a0R1?=
 =?utf-8?B?M0hISTd2a2tpQ1QyM3Q0THpORzh0ZUtVTURtU2cyYTdhODJ4T3czOUhkM2hD?=
 =?utf-8?B?YU5MVkZtT29vaUZhVUxrZjNpdWdHWkVla2l0cWdvZFlWVE11UWdxUGRxQlpu?=
 =?utf-8?B?SDJoN2FmZm5VSzBoRXlGV2gwNXErWnl6TENUdVZoVDZYbG4yZ3J0UCtjUGtv?=
 =?utf-8?B?S0krQzlJbDhuVnRUZ3FVYThiTFU1TlI3OEVnNURNdnNQa3gxYjcxcmpsdmZX?=
 =?utf-8?B?SFpxN0tiR2hTVlBkVGtzM1FBZm94eEtPTjZ0bjd2OTdVbm1KNHc4QT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <F29C09AAC82EA545B6A175410AF83ECC@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: BonBAqh7rFHF1CAuOO/aaiLVoGPwp56v8rw7LTkd9w0zmPEpt3ilafbIb4w6HIJnDO5cMum8gp7oaiheEb9UPKSramh/+OLZOnH02g8O8mIicvZema+qt1m3khhDYVpcIsxlh0ZQaUd3Qsa8pRRXR45pzKYqggR5yYPM7/J/BcJcWoRQcmV9iQET+ilhaL9xrKV8FhCsu1gjiwaE73NzXyqXgDtUFdbhgayq7xw+8xswSnPTFA9kpVkUcHVBqMVN4CNxT3G40+tZPdRMto9joW5It48WM+PgkTmu3VYAKxkKQ+Cn+IgIyxPpm3Q2X0Qz38a369wqdHbKDuQIQ+d5jQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PSAPR03MB6396.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a9ecfa1-dbe4-41d7-f982-08df60996093
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 02:06:37.6460
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: fX06SZsZIEV4eJJCDSgDiC9iuD0McZsSWRyR7T6+fFZGGcegUnD5SFEEkr37FIe4DhU/CMrF4m8MpKx7UxRbEQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY1PPFC8A6127C4
X-MTK: N

T24g5LiALCAyMDI2LTEyLTIxIGF0IDExOjMzICswMjAwLCBTYWthcmkgQWlsdXMgd3JvdGU6DQo+
IEhpIEt5cmllLA0KPiANCj4gVGhhbmtzIGZvciB0aGUgcGF0Y2guDQo+IA0KPiBPbiBTdW4sIERl
YyAyMCwgMjAyNiBhdCAwNjowMDoyNFBNICswODAwLCBLeXJpZSBXdSB3cm90ZToNCj4gPiBNZWRp
YSByZXF1ZXN0cyBjYW4gb3V0bGl2ZSB0aGVpciBtZWRpYSBmaWxlIGFuZCBkZXZub2RlDQo+ID4g
cmVnaXN0cmF0aW9uLiBQaW4NCj4gPiB0aGUgbW9kdWxlIG93bmluZyB0aGUgbWVkaWEgZGV2bm9k
ZSBiZWZvcmUgZW50ZXJpbmcgYSBjdXN0b20NCj4gPiByZXF1ZXN0DQo+ID4gYWxsb2NhdG9yIGFu
ZCByZXRhaW4gdGhhdCByZWZlcmVuY2UgdW50aWwgdGhlIGZpbmFsIHJlcXVlc3QgZnJlZQ0KPiA+
IGNhbGxiYWNrDQo+ID4gcmV0dXJucy4NCj4gPiANCj4gPiBTbmFwc2hvdCB0aGUgb3duZXIgdW5k
ZXIgZ3JhcGhfbXV0ZXgsIHJlamVjdCBhbiB1bnJlZ2lzdGVyZWQgZGV2aWNlDQo+ID4gb3INCj4g
PiB1bmxvYWRpbmcgbW9kdWxlLCBhbmQgYmFsYW5jZSB0aGUgcmVmZXJlbmNlIG9uIGFsbG9jYXRp
b24gYW5kIGZpbGUNCj4gPiBkZXNjcmlwdG9yIGZhaWx1cmVzLiBTYXZlIHRoZSBvd25lciBsb2Nh
bGx5IGJlZm9yZSByZXFfZnJlZSBjYW4NCj4gPiByZWxlYXNlIHRoZQ0KPiA+IHJlcXVlc3QgbWVt
b3J5Lg0KPiA+IA0KPiA+IERldGFjaCB0aGUgbWVkaWEgZGV2bm9kZSB1bmRlciBncmFwaF9tdXRl
eCBiZWZvcmUgdW5yZWdpc3RlcmluZyBpdC4NCj4gPiBSZXF1ZXN0IGFsbG9jYXRpb24gc25hcHNo
b3RzIGFuZCBwaW5zIHRoZSBjYWxsYmFjayBvd25lciB1bmRlciB0aGUNCj4gPiBzYW1lDQo+ID4g
bG9jaywgc28gaXQgY2Fubm90IGxvb2sgdXAgdGhlIG5vZGUgd2hpbGUgdGVhcmRvd24gcmVsZWFz
ZXMgaXQuDQo+IA0KPiBQaW5uaW5nIHRoZSBkcml2ZXIgbW9kdWxlIGlzbid0IGVub3VnaCBoZXJl
OiB5b3UgYWxzbyBuZWVkIHRvIG1ha2UNCj4gc3VyZSB0aGUNCj4gZGV2aWNlJ3MgY29udGV4dCBz
dHJ1Y3Qgc3RheXMgYXJvdW5kLiBJbnN0ZWFkLCBJJ2QgZG8gdGhpcyBjaGFuZ2UgYXMNCj4gcGFy
dA0KPiBvZiB0aGUgbWVkaWEgZGV2aWNlIHJlZmNvdW50aW5nIHBhdGNoZXMgKG9yIGFmdGVyIHRo
ZW0pLiBNZWhkaSBoYXMNCj4gYmVlbg0KPiB3b3JraW5nIG9uIHRoaXMgbW9zdCByZWNlbnRseSAo
Y2MnZCBidXQgZG9uJ3QgZXhwZWN0IGEgcXVpY2sgcmVwbHkpLg0KPiANCkhpIFNha2FyaSwNCg0K
VGhhbmtzIGZvciBwb2ludGluZyB0aGlzIG91dC4NCg0KWW91J3JlIHJpZ2h0LiBQaW5uaW5nIHRo
ZSBtb2R1bGUgb25seSBhZGRyZXNzZXMgdGhlIGNhbGxiYWNrIGNvZGUNCmxpZmV0aW1lOyBpdCBk
b2VzIG5vdCBrZWVwIHRoZSBtZWRpYV9kZXZpY2Ugb3IgaXRzIGVuY2xvc2luZyBkcml2ZXINCmNv
bnRleHQgYWxpdmUgYWZ0ZXIgdW5yZWdpc3RlciBvciB1bmJpbmQuIFRoZSBncmFwaF9tdXRleCBw
cm90ZWN0aW9uDQphcm91bmQgdGhlIGRldm5vZGUgbG9va3VwIGRvZXMgbm90IHByb3ZpZGUgdGhh
dCBsaWZldGltZSBndWFyYW50ZWUNCmVpdGhlci4NCg0KSSdsbCByZXdvcmsgdGhpcyBhcyBwYXJ0
IG9mLCBvciBvbiB0b3Agb2YsIHRoZSBtZWRpYS1kZXZpY2UgcmVmY291bnRpbmcNCmNoYW5nZXMs
IGFzIHlvdSBzdWdnZXN0LiBUaGUgZGV2aWNlIGFuZCBpdHMgY29udGV4dCBuZWVkIHRvIHJlbWFp
bg0KdmFsaWQNCnRocm91Z2ggcmVxdWVzdCBhbGxvY2F0aW9uIGFuZCBmaW5hbCByZWxlYXNlLCBp
bmNsdWRpbmcgcmVxX2ZyZWUsIHdpdGgNCm1hdGNoaW5nIHJlZmVyZW5jZSBkcm9wcyBvbiBhbGxv
Y2F0aW9uIGFuZCBmZC1jcmVhdGlvbiBmYWlsdXJlIHBhdGhzLg0KICANCkknbGwgcmV2aWV3IE1l
aGRpJ3Mgd29yayBiZWZvcmUgcG9zdGluZyBhbiB1cGRhdGVkIHZlcnNpb24sIGFuZCBjaGVjaw0K
dGhlDQpkZXBlbmRlbnQgcmVxdWVzdC1saWZldGltZSBjaGFuZ2VzIGluIHRoaXMgc2VyaWVzIGFn
YWluc3QgdGhlIHNhbWUNCm1vZGVsLg0KSSdsbCBhbHNvIHJlYXNzZXNzIHdoZXRoZXIgc2VwYXJh
dGUgbW9kdWxlIHBpbm5pbmcgaXMgc3RpbGwgbmVlZGVkIG9uY2UNCnRoYXQgbGlmZXRpbWUgbW9k
ZWwgaXMgaW4gcGxhY2UuDQoNClRoYW5rcywNCkt5cmllDQoNCj4gPiANCj4gPiBTaWduZWQtb2Zm
LWJ5OiBLeXJpZSBXdSA8a3lyaWUud3VAbWVkaWF0ZWsuY29tPg0KPiA+IC0tLQ0KPiA+IMKgZHJp
dmVycy9tZWRpYS9tYy9tYy1kZXZpY2UuY8KgIHzCoCA5ICsrKysrKy0tLQ0KPiA+IMKgZHJpdmVy
cy9tZWRpYS9tYy9tYy1yZXF1ZXN0LmMgfCAyMCArKysrKysrKysrKysrKysrKysrLQ0KPiA+IMKg
aW5jbHVkZS9tZWRpYS9tZWRpYS1yZXF1ZXN0LmggfMKgIDIgKysNCj4gPiDCoDMgZmlsZXMgY2hh
bmdlZCwgMjcgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkNCj4gPiANCj4gPiBkaWZmIC0t
Z2l0IGEvZHJpdmVycy9tZWRpYS9tYy9tYy1kZXZpY2UuYyBiL2RyaXZlcnMvbWVkaWEvbWMvbWMt
DQo+ID4gZGV2aWNlLmMNCj4gPiBpbmRleCBmOGVhN2NmZTEwYjIuLmIzMjM0ZTQyMjZkMyAxMDA2
NDQNCj4gPiAtLS0gYS9kcml2ZXJzL21lZGlhL21jL21jLWRldmljZS5jDQo+ID4gKysrIGIvZHJp
dmVycy9tZWRpYS9tYy9tYy1kZXZpY2UuYw0KPiA+IEBAIC04MTAsNiArODEwLDcgQEANCj4gPiBF
WFBPUlRfU1lNQk9MX0dQTChtZWRpYV9kZXZpY2VfdW5yZWdpc3Rlcl9lbnRpdHlfbm90aWZ5KTsN
Cj4gPiDCoA0KPiA+IMKgdm9pZCBtZWRpYV9kZXZpY2VfdW5yZWdpc3RlcihzdHJ1Y3QgbWVkaWFf
ZGV2aWNlICptZGV2KQ0KPiA+IMKgew0KPiA+ICsJc3RydWN0IG1lZGlhX2Rldm5vZGUgKmRldm5v
ZGU7DQo+ID4gwqAJc3RydWN0IG1lZGlhX2VudGl0eSAqZW50aXR5Ow0KPiA+IMKgCXN0cnVjdCBt
ZWRpYV9lbnRpdHkgKm5leHQ7DQo+ID4gwqAJc3RydWN0IG1lZGlhX2ludGVyZmFjZSAqaW50Ziwg
KnRtcF9pbnRmOw0KPiA+IEBAIC04NDksMTUgKzg1MCwxNyBAQCB2b2lkIG1lZGlhX2RldmljZV91
bnJlZ2lzdGVyKHN0cnVjdA0KPiA+IG1lZGlhX2RldmljZSAqbWRldikNCj4gPiDCoAkJbWVkaWFf
Z29ial9kZXN0cm95KCZpbnRmLT5ncmFwaF9vYmopOw0KPiA+IMKgCX0NCj4gPiDCoA0KPiA+ICsJ
LyogU3RvcCByZXF1ZXN0IGFsbG9jYXRvcnMgZnJvbSBmaW5kaW5nIHRoZSBub2RlIGJlZm9yZQ0K
PiA+IHJlbGVhc2luZyBpdC4gKi8NCj4gPiArCWRldm5vZGUgPSBtZGV2LT5kZXZub2RlOw0KPiA+
ICsJbWRldi0+ZGV2bm9kZSA9IE5VTEw7DQo+ID4gwqAJbXV0ZXhfdW5sb2NrKCZtZGV2LT5ncmFw
aF9tdXRleCk7DQo+ID4gwqANCj4gPiDCoAlkZXZfZGJnKG1kZXYtPmRldiwgIk1lZGlhIGRldmlj
ZSB1bnJlZ2lzdGVyZWRcbiIpOw0KPiA+IMKgDQo+ID4gwqAJZGVidWdmc19yZW1vdmVfcmVjdXJz
aXZlKG1kZXYtPm1lZGlhX2Rpcik7DQo+ID4gLQlkZXZpY2VfcmVtb3ZlX2ZpbGUoJm1kZXYtPmRl
dm5vZGUtPmRldiwgJmRldl9hdHRyX21vZGVsKTsNCj4gPiAtCW1lZGlhX2Rldm5vZGVfdW5yZWdp
c3RlcihtZGV2LT5kZXZub2RlKTsNCj4gPiArCWRldmljZV9yZW1vdmVfZmlsZSgmZGV2bm9kZS0+
ZGV2LCAmZGV2X2F0dHJfbW9kZWwpOw0KPiA+ICsJbWVkaWFfZGV2bm9kZV91bnJlZ2lzdGVyKGRl
dm5vZGUpOw0KPiA+IMKgCS8qIGRldm5vZGUgZnJlZSBpcyBoYW5kbGVkIGluIG1lZGlhX2Rldm5v
ZGVfKigpICovDQo+ID4gLQltZGV2LT5kZXZub2RlID0gTlVMTDsNCj4gPiDCoH0NCj4gPiDCoEVY
UE9SVF9TWU1CT0xfR1BMKG1lZGlhX2RldmljZV91bnJlZ2lzdGVyKTsNCj4gPiDCoA0KPiA+IGRp
ZmYgLS1naXQgYS9kcml2ZXJzL21lZGlhL21jL21jLXJlcXVlc3QuYyBiL2RyaXZlcnMvbWVkaWEv
bWMvbWMtDQo+ID4gcmVxdWVzdC5jDQo+ID4gaW5kZXggZTEzODdmMDM5NzgwLi42ZGU2MTNiOGNm
ZGQgMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy9tZWRpYS9tYy9tYy1yZXF1ZXN0LmMNCj4gPiAr
KysgYi9kcml2ZXJzL21lZGlhL21jL21jLXJlcXVlc3QuYw0KPiA+IEBAIC0xMyw4ICsxMywxMCBA
QA0KPiA+IMKgI2luY2x1ZGUgPGxpbnV4L2Fub25faW5vZGVzLmg+DQo+ID4gwqAjaW5jbHVkZSA8
bGludXgvZmlsZS5oPg0KPiA+IMKgI2luY2x1ZGUgPGxpbnV4L3JlZmNvdW50Lmg+DQo+ID4gKyNp
bmNsdWRlIDxsaW51eC9tb2R1bGUuaD4NCj4gPiDCoA0KPiA+IMKgI2luY2x1ZGUgPG1lZGlhL21l
ZGlhLWRldmljZS5oPg0KPiA+ICsjaW5jbHVkZSA8bWVkaWEvbWVkaWEtZGV2bm9kZS5oPg0KPiA+
IMKgI2luY2x1ZGUgPG1lZGlhL21lZGlhLXJlcXVlc3QuaD4NCj4gPiDCoA0KPiA+IMKgc3RhdGlj
IGNvbnN0IGNoYXIgKiBjb25zdCByZXF1ZXN0X3N0YXRlW10gPSB7DQo+ID4gQEAgLTYzLDYgKzY1
LDcgQEAgc3RhdGljIHZvaWQgbWVkaWFfcmVxdWVzdF9yZWxlYXNlKHN0cnVjdCBrcmVmDQo+ID4g
KmtyZWYpDQo+ID4gwqAJc3RydWN0IG1lZGlhX3JlcXVlc3QgKnJlcSA9DQo+ID4gwqAJCWNvbnRh
aW5lcl9vZihrcmVmLCBzdHJ1Y3QgbWVkaWFfcmVxdWVzdCwga3JlZik7DQo+ID4gwqAJc3RydWN0
IG1lZGlhX2RldmljZSAqbWRldiA9IHJlcS0+bWRldjsNCj4gPiArCXN0cnVjdCBtb2R1bGUgKm93
bmVyID0gcmVxLT5vd25lcjsNCj4gPiDCoA0KPiA+IMKgCWRldl9kYmcobWRldi0+ZGV2LCAicmVx
dWVzdDogcmVsZWFzZSAlc1xuIiwgcmVxLQ0KPiA+ID5kZWJ1Z19zdHIpOw0KPiA+IMKgDQo+ID4g
QEAgLTc2LDYgKzc5LDcgQEAgc3RhdGljIHZvaWQgbWVkaWFfcmVxdWVzdF9yZWxlYXNlKHN0cnVj
dCBrcmVmDQo+ID4gKmtyZWYpDQo+ID4gwqAJZWxzZQ0KPiA+IMKgCQlrZnJlZShyZXEpOw0KPiA+
IMKgCWF0b21pY19kZWMoJm1kZXYtPm51bV9yZXF1ZXN0cyk7DQo+ID4gKwltb2R1bGVfcHV0KG93
bmVyKTsNCj4gPiDCoH0NCj4gPiDCoA0KPiA+IMKgdm9pZCBtZWRpYV9yZXF1ZXN0X3B1dChzdHJ1
Y3QgbWVkaWFfcmVxdWVzdCAqcmVxKQ0KPiA+IEBAIC0yODksMTkgKzI5MywzMiBAQCBFWFBPUlRf
U1lNQk9MX0dQTChtZWRpYV9yZXF1ZXN0X2dldF9ieV9mZCk7DQo+ID4gwqBpbnQgbWVkaWFfcmVx
dWVzdF9hbGxvYyhzdHJ1Y3QgbWVkaWFfZGV2aWNlICptZGV2LCBpbnQgKmFsbG9jX2ZkKQ0KPiA+
IMKgew0KPiA+IMKgCXN0cnVjdCBtZWRpYV9yZXF1ZXN0ICpyZXE7DQo+ID4gKwlzdHJ1Y3QgbW9k
dWxlICpvd25lcjsNCj4gPiDCoAlpbnQgcmV0Ow0KPiA+IMKgDQo+ID4gwqAJLyogRWl0aGVyIGJv
dGggYXJlIE5VTEwgb3IgYm90aCBhcmUgbm9uLU5VTEwgKi8NCj4gPiDCoAlpZiAoV0FSTl9PTigh
bWRldi0+b3BzLT5yZXFfYWxsb2MgXiAhbWRldi0+b3BzLT5yZXFfZnJlZSkpDQo+ID4gwqAJCXJl
dHVybiAtRU5PTUVNOw0KPiA+IMKgDQo+ID4gKwkvKiBTbmFwc2hvdCB0aGUgY2FsbGJhY2sgb3du
ZXIgYmVmb3JlIHVucmVnaXN0ZXIgY2xlYXJzDQo+ID4gdGhlIGRldm5vZGUuICovDQo+ID4gKwlt
dXRleF9sb2NrKCZtZGV2LT5ncmFwaF9tdXRleCk7DQo+ID4gKwlvd25lciA9IG1kZXYtPmRldm5v
ZGUgPyBtZGV2LT5kZXZub2RlLT5jZGV2Lm93bmVyIDogTlVMTDsNCj4gPiArCWlmICghbWRldi0+
ZGV2bm9kZSB8fCAhdHJ5X21vZHVsZV9nZXQob3duZXIpKSB7DQo+ID4gKwkJbXV0ZXhfdW5sb2Nr
KCZtZGV2LT5ncmFwaF9tdXRleCk7DQo+ID4gKwkJcmV0dXJuIC1FTk9ERVY7DQo+ID4gKwl9DQo+
ID4gKwltdXRleF91bmxvY2soJm1kZXYtPmdyYXBoX211dGV4KTsNCj4gPiArDQo+ID4gwqAJaWYg
KG1kZXYtPm9wcy0+cmVxX2FsbG9jKQ0KPiA+IMKgCQlyZXEgPSBtZGV2LT5vcHMtPnJlcV9hbGxv
YyhtZGV2KTsNCj4gPiDCoAllbHNlDQo+ID4gwqAJCXJlcSA9IGt6YWxsb2Nfb2JqKCpyZXEpOw0K
PiA+IC0JaWYgKCFyZXEpDQo+ID4gKwlpZiAoIXJlcSkgew0KPiA+ICsJCW1vZHVsZV9wdXQob3du
ZXIpOw0KPiA+IMKgCQlyZXR1cm4gLUVOT01FTTsNCj4gPiArCX0NCj4gPiDCoA0KPiA+ICsJcmVx
LT5vd25lciA9IG93bmVyOw0KPiA+IMKgCXJlcS0+bWRldiA9IG1kZXY7DQo+ID4gwqAJcmVxLT5z
dGF0ZSA9IE1FRElBX1JFUVVFU1RfU1RBVEVfSURMRTsNCj4gPiDCoAlyZXEtPm51bV9pbmNvbXBs
ZXRlX29iamVjdHMgPSAwOw0KPiA+IEBAIC0zMzcsNiArMzU0LDcgQEAgaW50IG1lZGlhX3JlcXVl
c3RfYWxsb2Moc3RydWN0IG1lZGlhX2RldmljZQ0KPiA+ICptZGV2LCBpbnQgKmFsbG9jX2ZkKQ0K
PiA+IMKgCQltZGV2LT5vcHMtPnJlcV9mcmVlKHJlcSk7DQo+ID4gwqAJZWxzZQ0KPiA+IMKgCQlr
ZnJlZShyZXEpOw0KPiA+ICsJbW9kdWxlX3B1dChvd25lcik7DQo+ID4gwqANCj4gPiDCoAlyZXR1
cm4gcmV0Ow0KPiA+IMKgfQ0KPiA+IGRpZmYgLS1naXQgYS9pbmNsdWRlL21lZGlhL21lZGlhLXJl
cXVlc3QuaCBiL2luY2x1ZGUvbWVkaWEvbWVkaWEtDQo+ID4gcmVxdWVzdC5oDQo+ID4gaW5kZXgg
NDNlZDE4YzExYjUxLi4xMmZiYTM5ZjJkMDYgMTAwNjQ0DQo+ID4gLS0tIGEvaW5jbHVkZS9tZWRp
YS9tZWRpYS1yZXF1ZXN0LmgNCj4gPiArKysgYi9pbmNsdWRlL21lZGlhL21lZGlhLXJlcXVlc3Qu
aA0KPiA+IEBAIC00OSw2ICs0OSw3IEBAIHN0cnVjdCBtZWRpYV9yZXF1ZXN0X29iamVjdDsNCj4g
PiDCoC8qKg0KPiA+IMKgICogc3RydWN0IG1lZGlhX3JlcXVlc3QgLSBNZWRpYSBkZXZpY2UgcmVx
dWVzdA0KPiA+IMKgICogQG1kZXY6IE1lZGlhIGRldmljZSB0aGlzIHJlcXVlc3QgYmVsb25ncyB0
bw0KPiA+ICsgKiBAb3duZXI6IE1vZHVsZSBvd25pbmcgdGhlIHJlcXVlc3QgY2FsbGJhY2tzLCBw
aW5uZWQgdW50aWwNCj4gPiByZWxlYXNlIHJldHVybnMNCj4gPiDCoCAqIEBrcmVmOiBSZWZlcmVu
Y2UgY291bnQNCj4gPiDCoCAqIEBkZWJ1Z19zdHI6IFByZWZpeCBmb3IgZGVidWcgbWVzc2FnZXMg
KHByb2Nlc3MgbmFtZTpmZCkNCj4gPiDCoCAqIEBzdGF0ZTogVGhlIHN0YXRlIG9mIHRoZSByZXF1
ZXN0DQo+ID4gQEAgLTY0LDYgKzY1LDcgQEAgc3RydWN0IG1lZGlhX3JlcXVlc3Rfb2JqZWN0Ow0K
PiA+IMKgICovDQo+ID4gwqBzdHJ1Y3QgbWVkaWFfcmVxdWVzdCB7DQo+ID4gwqAJc3RydWN0IG1l
ZGlhX2RldmljZSAqbWRldjsNCj4gPiArCXN0cnVjdCBtb2R1bGUgKm93bmVyOw0KPiA+IMKgCXN0
cnVjdCBrcmVmIGtyZWY7DQo+ID4gwqAJY2hhciBkZWJ1Z19zdHJbVEFTS19DT01NX0xFTiArIDEx
XTsNCj4gPiDCoAllbnVtIG1lZGlhX3JlcXVlc3Rfc3RhdGUgc3RhdGU7DQo+IA0KDQo=
