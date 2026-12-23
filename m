Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=210.61.82.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798007475;
	b=U9loCt0VQ9Rbg9CBiHITQzOLT3FiTp+hDQw2W3bV2di8GS1oTspNevuPvhAyS7fwzj2t
	 DQJfruyy5MokFEYP7gb/dUs1kk8lHlurepE6kMzgWR12TA6f3x7sVIqiQO2QVSMOIlhQY
	 307lVY8h0RJFbgQdTWNzvb6smJ4/bjoHGW3QUX+R2+1yL1bAhRRh/ZxbAwzinBypK9M7f
	 lfvBxK1Zszwqd13OiaVIigP2/SzCW1WzXHCs5+Ei/qsXc7vLVM9QZDUDa7ko1M5ghK5ho
	 xsdJIBx2V1OEb1u6JfueonPWpDdFlxeAjomEy0DCqcshUcifrnNlb/IscuUYo1m3QBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007475;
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
	bh=Y1t0Ldfofi4qPyF3+ETmpwFrtDysyIsgpDow4y+86ec=;
	b=EeU6lwWIpKBFnCnVyxaiKr0NVj14dP+am7mUD9emoAzAmcTTP3wS+NmUb4RDCC2KHHjE
	 B15MO9gg+Lk1dJLEKIKtz3eMKULZQqk3/wfDrpl6RzH41D14UTKuwy6mgg5elDZipwqK1
	 buugZ9klAtS0HbD8nW+AmOh5DPsVrIlJlHk7PnCi2WNlJ8B9QGQkKvbltC3gNiCmxKT/I
	 d2erMIAOfvzoIA+RcG7T5ciKt6xV00bDy+L8b6+sWjLXjVgLEF+OkaAK3dUx7qaUcmsjn
	 jRV982DK8geNDYhZO1FcFuXry+MqWHfXOdfsWMn1eOcvU4ZWoa7+JpNv+XwqaA+jZjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=XRxk12Kt;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=pXVt98Ue;
	arc=fail smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EB73606A31A;
	Wed, 23 Dec 2026 06:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EB73606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=XRxk12Kt;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=pXVt98Ue
X-UUID: 707e3d74fe9a11f1a7aecdb2598be72c-20261223
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=Y1t0Ldfofi4qPyF3+ETmpwFrtDysyIsgpDow4y+86ec=;
	b=XRxk12KtEa6vU868m3/2DRxnTbDCe1n23CkgAY/Ywkvlj3vANHRPaLVx+9faPok6Ggp4TrCi9U7Ru7pBiVEt2UC1bivUk4l8AA+XBgngunjQuw5bFPJ0bU2GGxvDsi8lCzRfqxj6zsjrNvKIiW96vPXyjdcBFKBlHr1Ti4b6hxo=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:5ed4061a-3feb-4442-a457-598f2c2fde1c,IP:0,U
	RL:0,TC:0,Content:2,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:2
X-CID-META: VersionHash:d36851b,CLOUDID:b14cbb28-3d5d-44d8-8341-7b56beda557a,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|136|160|836|865|888|89
	8,TC:-5,Content:4|15|51|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,
	Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BR
	R:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 707e3d74fe9a11f1a7aecdb2598be72c-20261223
Received: from mtkmbs13n1.mediatek.inc [(172.21.101.193)] by mailgw02.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1329854513; Wed, 23 Dec 2026 14:31:09 +0800
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 23 Dec 2026 14:31:07 +0800
Received: from SG2PR04CU009.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 23 Dec 2026 14:31:07 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eHaOgi/Lro5cu12Y9Q9wAV87se4fWJDTNZ3D5PejnScgAcU7o/diSD2Oxk0S7gggfyBNmo8szEBuPjdXf4fghHxz0PHPP+HFNazWXcx/dccQmheMeGRELgePc+gAIz/mK0EAfOCbM6WMdnf4chE/1yL4BzNBtV/SQSBoP//EHZ2B95SLagKp4iIo2Anrs35ZLdpJne5AzSy9EtJjf9TldZgAhYKtKOV8lSAdBuoIfQWfuR8VgChj3h+jcgnQgX4zzIusMRQG7jGFrIRSkgcMGvT8Z72ZPrB7Yo2n57yyx2L8YiOS7UA4WIRvs3RC2NHyhOpHp9X6nCfaoDKkqHA0eQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y1t0Ldfofi4qPyF3+ETmpwFrtDysyIsgpDow4y+86ec=;
 b=KZ7T8Kg21TrBdq0QVvEspe4gjsOxMAOuIiGCBDTkPdA2Sm/3Exx5ZzZIl5c8zIMHgOlReb2uj0R1jAzOUyNEePg5AQx19ZNMEe7e2lzI1IxEqUll0c+wJ1FzBcXUj0u2gC+06JjG7OjXWvz80atJQJHA1FSF1+EMPWq6J3dRrdJF9QXyr7XtjPfLaCET+8mHWb4isWwyv+oCtFuYHDbgQSlKo0H0kU0N0izzYt6GoQZIpqivGhDA4Mt3ckjQCEmOCFs/yhO12RD5ELPEVVNhvpez+2icS6RsHtjIgUHYlEWRBLvtTaU7VfOKgGxp1caM/zTnFyEgunlKqPCMO/rwHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y1t0Ldfofi4qPyF3+ETmpwFrtDysyIsgpDow4y+86ec=;
 b=pXVt98Uees2cYaXRChmszohvlITlin3rNYrirdFtzgvg9/eM4gouX0Ci20UAPuU6a4pRF8Di0/s6Fpk9YGOR1bgNwAI7br6ZrBlbEHZfJDIODfgeQ35PyXNpdpiTOA2RDYu5QunraeJ8sQpcYJbsxxBvUMlqO++nlr0Yd3B3GLE=
Received: from PSAPR03MB6396.apcprd03.prod.outlook.com (2603:1096:301:a3::12)
 by JH0PR03MB7446.apcprd03.prod.outlook.com with HTTP via P2P; Wed, 23 Dec
 2026 06:31:04 +0000
Received: from PSAPR03MB6396.apcprd03.prod.outlook.com
 ([fe80::dba:9b76:9fde:3ab1]) by PSAPR03MB6396.apcprd03.prod.outlook.com
 ([fe80::dba:9b76:9fde:3ab1%6]) with mapi id 15.21.0709.015; Wed, 23 Dec 2026
 06:31:04 +0000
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
Thread-Index: AQHdkGkWvxS6T37GmE+Qq8mCIDkRkbdnO8MAgALxxgA=
Date: Wed, 23 Dec 2026 06:31:03 +0000
Message-ID: <8cf3eeaffc08eefe00db110ffa53b0d906d60502.camel@mediatek.com>
References: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
	 <20261220100028.2627682-31-kyrie.wu@mediatek.com>
	 <ayjyVov7NffAv6wG@kekkonen.localdomain>
In-Reply-To: <ayjyVov7NffAv6wG@kekkonen.localdomain>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: PSAPR03MB6396:EE_|JH0PR03MB7446:EE_
x-ms-publictraffictype: Email
client-request-id: d6e6b641-2469-4bd4-8e50-dcd0361d0d76
request-id: ee3baacf-5566-4277-a9c9-08df60be51a6
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|7416014|376014|18002099003|22082099003|261026140227099003|10067099003|261021121427099003|261022075727099003|261028144727099003|261102130727099003|261102123227099003|261026121527099003|261022105027099003|261021123027099003|261009223027099003|56012099006|4143699003|11063799006;
x-microsoft-antispam-message-info: udZ4FXQlbYFii+z5Oa+0UDLy/6xWU9yfFKUb8Y9kEKuaYdvKBJWSE1nV1/qIE4v6WhRS7fEwYbi5FXy0heIjTBYKofpPzGcjy/RZA8RzHLOnWVrjT0K1coqx8QgQfWTLsQnsVZFX+jLBBSjtK2ew9x1Q3Cp5F8MWtywaderbaDLyzmQ+2iPkepTASEaDsz9x75EFUAaYvs0fmVix2wAXGC+vRSx4Kfs3Z2i5vpGUHFYrH3iy2+bQ8izyAgvd/gsquhOWp3USYBvApJT15IUhtTja5hIFZC7xzAxj2a4lIfJoEl51E6mj36odye+bpT2tf7z8DTF8J3ImKVHYadJLQ/2rtQrTdmHf2Wy08Z4dZ1TQhWsEb76S0yZqdJ1aJQD5ogvwjmz53KZp0nk0cPQEC2xxJuWK0oKV++5L2cIamiy4vA0mHkXhz6F9Q076JQi0g2/XbDXra1niZDTopuM4rnop1bOqr8IBZsdyZn25X4piIHCs4PpEDDybvTnUc5Fhm7eXNj1UgtA24E6ZqGD2qdSzOd1eDK4Sali/liPDqyNJF2MgEg/anTQALmQZZeJH/mOPNYJr+IWxcdD+PX+DU8sitwHmAQZWxu86zttEBUfoRuUOJmfRHrJSVG4BWVwBXsKRIFEVKBJ/RRDkEEeD41I5O4AsGGg/J0pYdQPndUQ=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(18002099003)(22082099003)(261026140227099003)(10067099003)(261021121427099003)(261022075727099003)(261028144727099003)(261102130727099003)(261102123227099003)(261026121527099003)(261022105027099003)(261021123027099003)(261009223027099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?blRucGJQWElrcEVXVTBobEpoU3J6ZmJMa2RldFRodmcvTDFUTTMzKy9JeVNP?=
 =?utf-8?B?WEVjc1FsK3hIcG9oNldhajdnR1ZodFF5Q1p4K1dCT1Y0WjRWdGlRS2tCdzQv?=
 =?utf-8?B?MFI4NXR5V2U2WllKRjZJRjU5cU01V2lESktFQXV5OXBVbDh6bTNXK3p0emlU?=
 =?utf-8?B?eFE1NGh5UENtRmcwblRLRnplNlExdEZFaG5NYzJSNkUvQlkyVm1Ubml1QmlV?=
 =?utf-8?B?WXJGUnZ0eGtHdzdOT3paNG9NRU5nYThvSmFlZFRoUDE5WTJnRXVQalUxSWpE?=
 =?utf-8?B?bFdtOWlQcEFTRjFZNW9ZL2RSS0VQdEZPOWxxTWQzQ2ZRUzlWR0xnZnJVM0s3?=
 =?utf-8?B?UnBLRHdQR1d2ZmROVVRzTDRiQWVUQlBxZzdER0w3blZnc1VIYU8zTUcwQWdM?=
 =?utf-8?B?TmhaYnc2VnZQMTJrdlFuSVc1Z3AzUEY5aURPRGtnVlJCMWIraUgxMWdQN2Nx?=
 =?utf-8?B?RkpIbTBPQ05YdjZHYjZic0VDSCt4QWl6R0w0TjBuVGxETGZFRiszRTlqLzhs?=
 =?utf-8?B?UW54ejhUNWRDb1VhMFl4OWNtYkU0VDR3dW5sR1RFYTFnMGZWSlpONFdoZ3da?=
 =?utf-8?B?anpHQlIxMXpKVzBybGpER0lIdkFNVjRtQThPR3YxWk5qR2JXRUV0RHdWUlY0?=
 =?utf-8?B?bTErYnM4YURCWmRudHdFZnhMazJUeDdVTFA3SFM1SmtHZWM5T3luWjMwYWRy?=
 =?utf-8?B?dXo1Um02Y3I3SytnYWpZbm9Sa2NDSUh4bXdIa25sUzNlZHBUdWRPRFM5MXJz?=
 =?utf-8?B?aTUxbWg1L1RCK2ZCeG1tVzBGSEoycEVScDRZZWZNWFVnd1N5cFliUnpVUitT?=
 =?utf-8?B?UGdLWitnbnc0SkdoRHEvb041TVlheUY0c0xkZG9GSWUzak1PQ2FFMHZWaTMw?=
 =?utf-8?B?V3J6MDRLeGsxZFBqRUM5M2xicVJDUmZFSllCaHF4VWdoQzdqSVVtUGxBRkZF?=
 =?utf-8?B?VTl2U1dpMjVsNXBMeGdtWUJiV05Db2NNVVlLcFBPYkpTRzc4MWpkSURjcUtp?=
 =?utf-8?B?dTJHQldTVEdxVTZZcStmdmxPUGhOTlgyQ3NFZERTb2RpOGsxaFlyMjJZa2lp?=
 =?utf-8?B?Tjd5RHpGTGJuMjFMYW5DbysxNGZnOGxRd0VlNnBHK3VWWk9aWjAwYkZ6UXN1?=
 =?utf-8?B?NkNOcWM3ZkZidk1QaW96K1c1R21tSWw2bFRFRGJ0THUyT1hFWDFTT2FCeEdu?=
 =?utf-8?B?MW04RlFqN1JVNTBHZnd0TzQ0Ly9TMzNQMkNEN043UFNibUg1b3FIM2p5S21K?=
 =?utf-8?B?eXgrcG83aUZNTFF5Y2lZQUpWdmg1aEU2S09NMlpUOHFqQ3VVTkhhcENnL0dH?=
 =?utf-8?B?MEtSV2xQRW40OTNZVzNzZE92b3JDR2hKd3lGTXVPclE3THcyQXhzNHBRTnNv?=
 =?utf-8?B?aHpVaGRodU0vVnJJRzUvRURLZE4rNWNrTnFjZk02M1pWZndua2QxSTUyOEhU?=
 =?utf-8?B?TnVKeEZJWTJQdEg4d3VoUU5jQjR2ZGdZS05iUXgyb0FENkpkWHNUWjJVd3Na?=
 =?utf-8?B?bVR2bDQ2V0c4dGRMMzJtM0JmRyttbi9FWU8yUW5Pc1RVMzZENjhYSFRydHVS?=
 =?utf-8?B?b1hscG9FUUJ5SGZCejlGKzhRZVRMeTFlckNVWnYydmMyYzc4YVNhNzYzN3l0?=
 =?utf-8?B?R1lieXdUbDFhUmVEWllsdVVUTzdDdjFMVkVrSm9UZ1BxL1UxcmlKZnpqRkVY?=
 =?utf-8?B?bStqMGxsdDExeFBIZjE2YUtUTzhDdUlnN3lwUmxXTGJvRmRjSVAvcnJxR0F3?=
 =?utf-8?B?aEJNcStqNEdpbW5mY3lwYjdaWjhPVHR6blZQN2x6UWJ4YXBkMmdLeDM1VjZ0?=
 =?utf-8?B?aVRTWWhlRDNkRmc2QkxVcUlrb0NHOG5mYjhWRVVBbDZkSTR2d1JHWGwwSVNt?=
 =?utf-8?B?c1R4SDdnS2hjVi94U2ZCbEltWXNqbG91cjNVTVp5ZmVOamZaM2lvcVJkN0ZT?=
 =?utf-8?B?YklPRUpjN09PVFM2UEJyc2FraGNuaXpaYWVjcU1zZzlKdkxYaHkxbTl3cXIz?=
 =?utf-8?B?TlRMMTNrUmtNMUdQdThNYzh1MFhJcmlqN0dYRzZ6SFc1K3YyeFFpZGl2cng1?=
 =?utf-8?B?YVhlbzlpL0FtVzlNeEhINk5lV3IrNHA1MGVmQ0lKWE1GQ3pjM2hwbDIvdlZD?=
 =?utf-8?B?RjdxcVM0aVFpSzdKTzJkUWU1Mm1idktTTzVVMk1IZm03MmlBSUVKU2w3S3ZI?=
 =?utf-8?B?bDRUQUFudDZTVHRTbnBMdWU5dnVRRXFpZ1IzeTgwemJHVnI4dHdqdVNmOTBK?=
 =?utf-8?B?L0h4SkZPNE51aDJEVkZmbmd4aVlpdTZGRjM5ZmNwVVJaeVhPUG1OQmNZZkJE?=
 =?utf-8?B?NnFvUngza3V4c0ZmajhKcUdvTWV0NUFEdHZ1MGhqbUNkODZhNStadz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <B6605FAAE1AAA748A9B2752654D14262@apcprd03.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: MNw2iv/w1ccoZnBQr98X++7aiTktft+b8ammVFP0zEivOf091kl0D/TbpID21PtS+Mp+LUWQ282ixh/PGQDHXhWdZ6rWjqLaWWX4DCgTiR+weBNMjjXvi1V7mQXAbX9/GGHTUk15CS25S97SaSWpAxHy+njwRvGy7JTrKrEybQf5WU66KwLD/X2mk14RweijaaToUdKngrjskXUEjmAjMxloscwG8bv2AwQlcGB3MlSN3fuK5zzXnK0s4wEw0fZDOxjRCZX2GtnkUQUkKHce5iVs2qZzDYvCPhlUtceCKCQ2JvtXlSKMzbe4tQibP6Z+7hUUs3pxTXKMhcA2seF1Iw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PSAPR03MB6396.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ee3baacf-5566-4277-a9c9-08df60be51a6
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 06:31:03.9390
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: PBTvgCc67MDZRZnZygcPDJKqOvZwZpHEAQNNDj9dJ6Lj+qSDv9nHIJ02mInZ/aO/VMFLoQwM2RflpSZQ8siILg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: JH0PR03MB7446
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
Y2MnZCBidXQgZG9uJ3QgZXhwZWN0IGEgcXVpY2sgcmVwbHkpLg0KPiANCkhpIE1laGRpLA0KDQpT
YWthcmkgbWVudGlvbmVkIHRoYXQgeW91J3ZlIGJlZW4gd29ya2luZyBvbiBtZWRpYS1kZXZpY2Ug
cmVmY291bnRpbmcuDQpDb3VsZCB5b3Ugc2hhcmUgdGhlIGN1cnJlbnQgc3RhdHVzIGFuZCBwb2lu
dCBtZSB0byB0aGUgbGF0ZXN0IHBhdGNoZXMNCm9yIGEgcHVibGljIGJyYW5jaCwgaWYgYXZhaWxh
YmxlPw0KDQpJJ20gd29ya2luZyBvbiBtZWRpYS1yZXF1ZXN0IGxpZmV0aW1lIGZpeGVzIGZvciB0
aGUgTVRLIGRlY29kZXIuIERvDQp5b3VyIGNoYW5nZXMgYWxzbyBrZWVwIHRoZSBtZWRpYV9kZXZp
Y2UgYW5kIGl0cyBlbmNsb3NpbmcgZHJpdmVyDQpjb250ZXh0IGFsaXZlIHVudGlsIHRoZSBmaW5h
bCByZXF1ZXN0IHJlbGVhc2UsIGluY2x1ZGluZyByZXFfZnJlZT8NCkknZCBsaWtlIHRvIHVuZGVy
c3RhbmQgd2hhdCBhZGRpdGlvbmFsIHJlcXVlc3Qtc2lkZSBjaGFuZ2VzIHdvdWxkDQpiZSBuZWVk
ZWQgb24gdG9wIG9mIHlvdXIgd29yay4NCg0KVGhhbmtzLA0KS3lyaWUNCj4gPiANCj4gPiBTaWdu
ZWQtb2ZmLWJ5OiBLeXJpZSBXdSA8a3lyaWUud3VAbWVkaWF0ZWsuY29tPg0KPiA+IC0tLQ0KPiA+
IMKgZHJpdmVycy9tZWRpYS9tYy9tYy1kZXZpY2UuY8KgIHzCoCA5ICsrKysrKy0tLQ0KPiA+IMKg
ZHJpdmVycy9tZWRpYS9tYy9tYy1yZXF1ZXN0LmMgfCAyMCArKysrKysrKysrKysrKysrKysrLQ0K
PiA+IMKgaW5jbHVkZS9tZWRpYS9tZWRpYS1yZXF1ZXN0LmggfMKgIDIgKysNCj4gPiDCoDMgZmls
ZXMgY2hhbmdlZCwgMjcgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkNCj4gPiANCj4gPiBk
aWZmIC0tZ2l0IGEvZHJpdmVycy9tZWRpYS9tYy9tYy1kZXZpY2UuYyBiL2RyaXZlcnMvbWVkaWEv
bWMvbWMtDQo+ID4gZGV2aWNlLmMNCj4gPiBpbmRleCBmOGVhN2NmZTEwYjIuLmIzMjM0ZTQyMjZk
MyAxMDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJzL21lZGlhL21jL21jLWRldmljZS5jDQo+ID4gKysr
IGIvZHJpdmVycy9tZWRpYS9tYy9tYy1kZXZpY2UuYw0KPiA+IEBAIC04MTAsNiArODEwLDcgQEAN
Cj4gPiBFWFBPUlRfU1lNQk9MX0dQTChtZWRpYV9kZXZpY2VfdW5yZWdpc3Rlcl9lbnRpdHlfbm90
aWZ5KTsNCj4gPiDCoA0KPiA+IMKgdm9pZCBtZWRpYV9kZXZpY2VfdW5yZWdpc3RlcihzdHJ1Y3Qg
bWVkaWFfZGV2aWNlICptZGV2KQ0KPiA+IMKgew0KPiA+ICsJc3RydWN0IG1lZGlhX2Rldm5vZGUg
KmRldm5vZGU7DQo+ID4gwqAJc3RydWN0IG1lZGlhX2VudGl0eSAqZW50aXR5Ow0KPiA+IMKgCXN0
cnVjdCBtZWRpYV9lbnRpdHkgKm5leHQ7DQo+ID4gwqAJc3RydWN0IG1lZGlhX2ludGVyZmFjZSAq
aW50ZiwgKnRtcF9pbnRmOw0KPiA+IEBAIC04NDksMTUgKzg1MCwxNyBAQCB2b2lkIG1lZGlhX2Rl
dmljZV91bnJlZ2lzdGVyKHN0cnVjdA0KPiA+IG1lZGlhX2RldmljZSAqbWRldikNCj4gPiDCoAkJ
bWVkaWFfZ29ial9kZXN0cm95KCZpbnRmLT5ncmFwaF9vYmopOw0KPiA+IMKgCX0NCj4gPiDCoA0K
PiA+ICsJLyogU3RvcCByZXF1ZXN0IGFsbG9jYXRvcnMgZnJvbSBmaW5kaW5nIHRoZSBub2RlIGJl
Zm9yZQ0KPiA+IHJlbGVhc2luZyBpdC4gKi8NCj4gPiArCWRldm5vZGUgPSBtZGV2LT5kZXZub2Rl
Ow0KPiA+ICsJbWRldi0+ZGV2bm9kZSA9IE5VTEw7DQo+ID4gwqAJbXV0ZXhfdW5sb2NrKCZtZGV2
LT5ncmFwaF9tdXRleCk7DQo+ID4gwqANCj4gPiDCoAlkZXZfZGJnKG1kZXYtPmRldiwgIk1lZGlh
IGRldmljZSB1bnJlZ2lzdGVyZWRcbiIpOw0KPiA+IMKgDQo+ID4gwqAJZGVidWdmc19yZW1vdmVf
cmVjdXJzaXZlKG1kZXYtPm1lZGlhX2Rpcik7DQo+ID4gLQlkZXZpY2VfcmVtb3ZlX2ZpbGUoJm1k
ZXYtPmRldm5vZGUtPmRldiwgJmRldl9hdHRyX21vZGVsKTsNCj4gPiAtCW1lZGlhX2Rldm5vZGVf
dW5yZWdpc3RlcihtZGV2LT5kZXZub2RlKTsNCj4gPiArCWRldmljZV9yZW1vdmVfZmlsZSgmZGV2
bm9kZS0+ZGV2LCAmZGV2X2F0dHJfbW9kZWwpOw0KPiA+ICsJbWVkaWFfZGV2bm9kZV91bnJlZ2lz
dGVyKGRldm5vZGUpOw0KPiA+IMKgCS8qIGRldm5vZGUgZnJlZSBpcyBoYW5kbGVkIGluIG1lZGlh
X2Rldm5vZGVfKigpICovDQo+ID4gLQltZGV2LT5kZXZub2RlID0gTlVMTDsNCj4gPiDCoH0NCj4g
PiDCoEVYUE9SVF9TWU1CT0xfR1BMKG1lZGlhX2RldmljZV91bnJlZ2lzdGVyKTsNCj4gPiDCoA0K
PiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL21lZGlhL21jL21jLXJlcXVlc3QuYyBiL2RyaXZlcnMv
bWVkaWEvbWMvbWMtDQo+ID4gcmVxdWVzdC5jDQo+ID4gaW5kZXggZTEzODdmMDM5NzgwLi42ZGU2
MTNiOGNmZGQgMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy9tZWRpYS9tYy9tYy1yZXF1ZXN0LmMN
Cj4gPiArKysgYi9kcml2ZXJzL21lZGlhL21jL21jLXJlcXVlc3QuYw0KPiA+IEBAIC0xMyw4ICsx
MywxMCBAQA0KPiA+IMKgI2luY2x1ZGUgPGxpbnV4L2Fub25faW5vZGVzLmg+DQo+ID4gwqAjaW5j
bHVkZSA8bGludXgvZmlsZS5oPg0KPiA+IMKgI2luY2x1ZGUgPGxpbnV4L3JlZmNvdW50Lmg+DQo+
ID4gKyNpbmNsdWRlIDxsaW51eC9tb2R1bGUuaD4NCj4gPiDCoA0KPiA+IMKgI2luY2x1ZGUgPG1l
ZGlhL21lZGlhLWRldmljZS5oPg0KPiA+ICsjaW5jbHVkZSA8bWVkaWEvbWVkaWEtZGV2bm9kZS5o
Pg0KPiA+IMKgI2luY2x1ZGUgPG1lZGlhL21lZGlhLXJlcXVlc3QuaD4NCj4gPiDCoA0KPiA+IMKg
c3RhdGljIGNvbnN0IGNoYXIgKiBjb25zdCByZXF1ZXN0X3N0YXRlW10gPSB7DQo+ID4gQEAgLTYz
LDYgKzY1LDcgQEAgc3RhdGljIHZvaWQgbWVkaWFfcmVxdWVzdF9yZWxlYXNlKHN0cnVjdCBrcmVm
DQo+ID4gKmtyZWYpDQo+ID4gwqAJc3RydWN0IG1lZGlhX3JlcXVlc3QgKnJlcSA9DQo+ID4gwqAJ
CWNvbnRhaW5lcl9vZihrcmVmLCBzdHJ1Y3QgbWVkaWFfcmVxdWVzdCwga3JlZik7DQo+ID4gwqAJ
c3RydWN0IG1lZGlhX2RldmljZSAqbWRldiA9IHJlcS0+bWRldjsNCj4gPiArCXN0cnVjdCBtb2R1
bGUgKm93bmVyID0gcmVxLT5vd25lcjsNCj4gPiDCoA0KPiA+IMKgCWRldl9kYmcobWRldi0+ZGV2
LCAicmVxdWVzdDogcmVsZWFzZSAlc1xuIiwgcmVxLQ0KPiA+ID5kZWJ1Z19zdHIpOw0KPiA+IMKg
DQo+ID4gQEAgLTc2LDYgKzc5LDcgQEAgc3RhdGljIHZvaWQgbWVkaWFfcmVxdWVzdF9yZWxlYXNl
KHN0cnVjdCBrcmVmDQo+ID4gKmtyZWYpDQo+ID4gwqAJZWxzZQ0KPiA+IMKgCQlrZnJlZShyZXEp
Ow0KPiA+IMKgCWF0b21pY19kZWMoJm1kZXYtPm51bV9yZXF1ZXN0cyk7DQo+ID4gKwltb2R1bGVf
cHV0KG93bmVyKTsNCj4gPiDCoH0NCj4gPiDCoA0KPiA+IMKgdm9pZCBtZWRpYV9yZXF1ZXN0X3B1
dChzdHJ1Y3QgbWVkaWFfcmVxdWVzdCAqcmVxKQ0KPiA+IEBAIC0yODksMTkgKzI5MywzMiBAQCBF
WFBPUlRfU1lNQk9MX0dQTChtZWRpYV9yZXF1ZXN0X2dldF9ieV9mZCk7DQo+ID4gwqBpbnQgbWVk
aWFfcmVxdWVzdF9hbGxvYyhzdHJ1Y3QgbWVkaWFfZGV2aWNlICptZGV2LCBpbnQgKmFsbG9jX2Zk
KQ0KPiA+IMKgew0KPiA+IMKgCXN0cnVjdCBtZWRpYV9yZXF1ZXN0ICpyZXE7DQo+ID4gKwlzdHJ1
Y3QgbW9kdWxlICpvd25lcjsNCj4gPiDCoAlpbnQgcmV0Ow0KPiA+IMKgDQo+ID4gwqAJLyogRWl0
aGVyIGJvdGggYXJlIE5VTEwgb3IgYm90aCBhcmUgbm9uLU5VTEwgKi8NCj4gPiDCoAlpZiAoV0FS
Tl9PTighbWRldi0+b3BzLT5yZXFfYWxsb2MgXiAhbWRldi0+b3BzLT5yZXFfZnJlZSkpDQo+ID4g
wqAJCXJldHVybiAtRU5PTUVNOw0KPiA+IMKgDQo+ID4gKwkvKiBTbmFwc2hvdCB0aGUgY2FsbGJh
Y2sgb3duZXIgYmVmb3JlIHVucmVnaXN0ZXIgY2xlYXJzDQo+ID4gdGhlIGRldm5vZGUuICovDQo+
ID4gKwltdXRleF9sb2NrKCZtZGV2LT5ncmFwaF9tdXRleCk7DQo+ID4gKwlvd25lciA9IG1kZXYt
PmRldm5vZGUgPyBtZGV2LT5kZXZub2RlLT5jZGV2Lm93bmVyIDogTlVMTDsNCj4gPiArCWlmICgh
bWRldi0+ZGV2bm9kZSB8fCAhdHJ5X21vZHVsZV9nZXQob3duZXIpKSB7DQo+ID4gKwkJbXV0ZXhf
dW5sb2NrKCZtZGV2LT5ncmFwaF9tdXRleCk7DQo+ID4gKwkJcmV0dXJuIC1FTk9ERVY7DQo+ID4g
Kwl9DQo+ID4gKwltdXRleF91bmxvY2soJm1kZXYtPmdyYXBoX211dGV4KTsNCj4gPiArDQo+ID4g
wqAJaWYgKG1kZXYtPm9wcy0+cmVxX2FsbG9jKQ0KPiA+IMKgCQlyZXEgPSBtZGV2LT5vcHMtPnJl
cV9hbGxvYyhtZGV2KTsNCj4gPiDCoAllbHNlDQo+ID4gwqAJCXJlcSA9IGt6YWxsb2Nfb2JqKCpy
ZXEpOw0KPiA+IC0JaWYgKCFyZXEpDQo+ID4gKwlpZiAoIXJlcSkgew0KPiA+ICsJCW1vZHVsZV9w
dXQob3duZXIpOw0KPiA+IMKgCQlyZXR1cm4gLUVOT01FTTsNCj4gPiArCX0NCj4gPiDCoA0KPiA+
ICsJcmVxLT5vd25lciA9IG93bmVyOw0KPiA+IMKgCXJlcS0+bWRldiA9IG1kZXY7DQo+ID4gwqAJ
cmVxLT5zdGF0ZSA9IE1FRElBX1JFUVVFU1RfU1RBVEVfSURMRTsNCj4gPiDCoAlyZXEtPm51bV9p
bmNvbXBsZXRlX29iamVjdHMgPSAwOw0KPiA+IEBAIC0zMzcsNiArMzU0LDcgQEAgaW50IG1lZGlh
X3JlcXVlc3RfYWxsb2Moc3RydWN0IG1lZGlhX2RldmljZQ0KPiA+ICptZGV2LCBpbnQgKmFsbG9j
X2ZkKQ0KPiA+IMKgCQltZGV2LT5vcHMtPnJlcV9mcmVlKHJlcSk7DQo+ID4gwqAJZWxzZQ0KPiA+
IMKgCQlrZnJlZShyZXEpOw0KPiA+ICsJbW9kdWxlX3B1dChvd25lcik7DQo+ID4gwqANCj4gPiDC
oAlyZXR1cm4gcmV0Ow0KPiA+IMKgfQ0KPiA+IGRpZmYgLS1naXQgYS9pbmNsdWRlL21lZGlhL21l
ZGlhLXJlcXVlc3QuaCBiL2luY2x1ZGUvbWVkaWEvbWVkaWEtDQo+ID4gcmVxdWVzdC5oDQo+ID4g
aW5kZXggNDNlZDE4YzExYjUxLi4xMmZiYTM5ZjJkMDYgMTAwNjQ0DQo+ID4gLS0tIGEvaW5jbHVk
ZS9tZWRpYS9tZWRpYS1yZXF1ZXN0LmgNCj4gPiArKysgYi9pbmNsdWRlL21lZGlhL21lZGlhLXJl
cXVlc3QuaA0KPiA+IEBAIC00OSw2ICs0OSw3IEBAIHN0cnVjdCBtZWRpYV9yZXF1ZXN0X29iamVj
dDsNCj4gPiDCoC8qKg0KPiA+IMKgICogc3RydWN0IG1lZGlhX3JlcXVlc3QgLSBNZWRpYSBkZXZp
Y2UgcmVxdWVzdA0KPiA+IMKgICogQG1kZXY6IE1lZGlhIGRldmljZSB0aGlzIHJlcXVlc3QgYmVs
b25ncyB0bw0KPiA+ICsgKiBAb3duZXI6IE1vZHVsZSBvd25pbmcgdGhlIHJlcXVlc3QgY2FsbGJh
Y2tzLCBwaW5uZWQgdW50aWwNCj4gPiByZWxlYXNlIHJldHVybnMNCj4gPiDCoCAqIEBrcmVmOiBS
ZWZlcmVuY2UgY291bnQNCj4gPiDCoCAqIEBkZWJ1Z19zdHI6IFByZWZpeCBmb3IgZGVidWcgbWVz
c2FnZXMgKHByb2Nlc3MgbmFtZTpmZCkNCj4gPiDCoCAqIEBzdGF0ZTogVGhlIHN0YXRlIG9mIHRo
ZSByZXF1ZXN0DQo+ID4gQEAgLTY0LDYgKzY1LDcgQEAgc3RydWN0IG1lZGlhX3JlcXVlc3Rfb2Jq
ZWN0Ow0KPiA+IMKgICovDQo+ID4gwqBzdHJ1Y3QgbWVkaWFfcmVxdWVzdCB7DQo+ID4gwqAJc3Ry
dWN0IG1lZGlhX2RldmljZSAqbWRldjsNCj4gPiArCXN0cnVjdCBtb2R1bGUgKm93bmVyOw0KPiA+
IMKgCXN0cnVjdCBrcmVmIGtyZWY7DQo+ID4gwqAJY2hhciBkZWJ1Z19zdHJbVEFTS19DT01NX0xF
TiArIDExXTsNCj4gPiDCoAllbnVtIG1lZGlhX3JlcXVlc3Rfc3RhdGUgc3RhdGU7DQo+IA0KDQo=
