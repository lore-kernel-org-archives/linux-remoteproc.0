Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.94
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798469926;
	b=j+78hSMSaOQVEau7UvWA6vJP0do/9UED/5BtfNRi0HqvUFIWjj2d70fLLs5z+ephQ3wy
	 ot6y1oX9HsH0sxk1h3Oi/y/3kE58GNxg8Ybx99HbfZKTWdgnoLjy7h6V4Gz2FjfFQqzTr
	 WdENbLwT0zd8TD2TSXGKxC+eLqJwD0Ho7oiIAUynCGAx4VeoNYzMMaZ1yDDtXg3FHCjye
	 wDy0T24h9vkKtEuPrrL5C1wtQm9oHJhQwdHwC7TEGe3xnRwyXab+MT4c7/BWsVScwMzyM
	 ozr9Q1IFP84amhLWNgPA1BQgq5XCKsFlypuvWuvog4YIlsLj4J4e8JsMC0ubFYSYpzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469926;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=JttR8QEhjYUaNrN0QsGvi0KtaiAx1Lm2Pkdy89ZVqXE=;
	b=AYWTf2+ToLdZ4Q7I0bBK9+zP+gKms+Uml7xwDJh+TkwjDBjbJzfj+16OnvWsVxxh+on+
	 COIPw+6YEGH5zzqlRCPIV0JebHoF4+0mMSahWMt2hKhhlvrvgnKF4eqcjxrvAIUZTrrte
	 Lypkq5bU1D+3VrTI6DehJLZdCi2zFlSRjQukxUu4HIg7z/RUbpKGqlFNi1J4bJY+3tDLx
	 c05fBjpCef8pLgPOZhTWsfHjO2FjHC/m6a7Bsa4ChYWXhHF/J2NFT8B89DTVvICg6SX8T
	 MdC6rTvKUWw91+FV0iS9K1RL0Ut/Ic+J/H5BnGmunqbM0lRofFFNXSnC445uwNLLtmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atlr-engineering.com;
	spf=pass smtp.mailfrom=atlr-engineering.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.94
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11023094.outbound.protection.outlook.com [40.107.162.94])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0FFB606A31F;
	Mon, 28 Dec 2026 14:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0FFB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=atlr-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atlr-engineering.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ezjuwlVEqMd6XvuG8hw9bsWdtBEhPGbXrjsNPqXP35GdNEPcMjFn/T7jXMjv5nzlJmxJwfY6/mUDvf/yjdEUKql+zrS6JjoG+YN7LkSuMaT2w37XfDKGycuLgWAQy3Cnp1T9KkuOfZU8GegTRvmlAexvp8umHKrWxSAkR8qwFzdKN16ftoi5hvUnyLGOO5W9dgv2zXffz1T+3AOuWl2rvlnUOBv20lS1ixDZgrQfMk5MhuKoupTdKm55lThyivRhGctkMmwgyoSet57sDOzHyv4N7OGIYSSUi1Aen0zkEoH8vQTEU6DjToj21ow5N43D2fxBqVc6cOtcTbvK/2LwJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JttR8QEhjYUaNrN0QsGvi0KtaiAx1Lm2Pkdy89ZVqXE=;
 b=CD58LPErx3zefcBc6wc+1gNbH9S8o1D+15S4aAkry+6DXYMzJP7M5oTwiWLbkGME3oS4YVWhgKqQQHGnki1TGAaaBf8YF+t1gWHEBarysryOhhoNCjWwi1lY0BcEcXavl828GKUs1djfgi3ADcEBpgP8B9b6HIEN2EbcCK3QADGkhwpdOZebQZ1f3H8IfxLOpUJu8+bHmfznQ8mWykAmv/C7PtgubW2iJgcbMKjOt0sROLqeOjhwvEiJw4cZjH5jx+RksLTzGWAfxqb75MngPPcz3Z1uIAG3W8h+9/ECVNYuURWoiAPQrRFZE8PwE2cNL0QNpB72OpBXb9tHR8VpAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=atlr-engineering.com; dmarc=pass action=none
 header.from=atlr-engineering.com; dkim=pass header.d=atlr-engineering.com;
 arc=none
Received: from VE1PR06MB7086.eurprd06.prod.outlook.com (2603:10a6:800:1b1::24)
 by VI6PPF1FAC3F7B7.eurprd06.prod.outlook.com with HTTP via P2P; Mon, 28 Dec
 2026 14:58:42 +0000
Received: from VE1PR06MB7086.eurprd06.prod.outlook.com
 ([fe80::a84:ce4c:fbd1:4704]) by VE1PR06MB7086.eurprd06.prod.outlook.com
 ([fe80::a84:ce4c:fbd1:4704%5]) with mapi id 15.21.0755.012; Mon, 28 Dec 2026
 14:58:42 +0000
From: Alexandre Rapaille <arapaille@atlr-engineering.com>
To: Olivier Pinard <olivierpinard92@gmail.com>
CC: Bjorn Andersson <andersson@kernel.org>, Mathieu Poirier
	<mathieu.poirier@linaro.org>, "linux-remoteproc@vger.kernel.org"
	<linux-remoteproc@vger.kernel.org>, "linux-arm-msm@vger.kernel.org"
	<linux-arm-msm@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] rpmsg: qcom_smd: Make the bounce buffer as large as the
 FIFO
Thread-Topic: [PATCH] rpmsg: qcom_smd: Make the bounce buffer as large as the
 FIFO
Thread-Index: AQHdltu+hJ0jFQ+W8UO9h32YQ7rPCLdyieFa
Date: Mon, 28 Dec 2026 14:58:42 +0000
Message-ID:
 <VE1PR06MB70868763496B331DE1D5835C8522A@VE1PR06MB7086.eurprd06.prod.outlook.com>
References: <43388c5c-6c23-428d-b14d-012fd629c5c6@gmail.com>
In-Reply-To: <43388c5c-6c23-428d-b14d-012fd629c5c6@gmail.com>
Accept-Language: fr-FR, en-US
Content-Language: fr-FR
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=atlr-engineering.com;
x-ms-traffictypediagnostic: VE1PR06MB7086:EE_|VI6PPF1FAC3F7B7:EE_
x-ms-publictraffictype: Email
client-request-id: 3688babe-21a8-45cb-b459-56b8666054a7
request-id: 67fadfd3-72fa-4f7e-62cf-08df64f31035
x-ms-office365-filtering-correlation-id: 67fadfd3-72fa-4f7e-62cf-08df64f31035
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|10070799003|261223233116899003|10067099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261102123227099003|38070700021|56012099006|22082099003|18002099003;
x-microsoft-antispam-message-info:
 4uHMWD1OTeLdEvCCBUPMKyLldYpO2sYYeTT6M2sLl6ZM15M3LP8gsZxDwa6Kq+MkjfGq6fFtcHrxT+VO13UFZeHO0eQn5ARjpQKcq1K536KwhEwUnKqqrHH6zo2Xqg2Lmp9shcFml5p+axL6Z7d+Q2L+RnVw4JvUSfHq/AT3c50RgaJy5kWFsUGKhOhAnriyk2Sd2gkaXtE9OpgXv4fQKsynGujFTADoS0PxFv8lECOOBBUFeeguoHNZaIHMGQbwjy3cXR8cPQGyirhp0swcriWKGBav9X37X11F7Os5vqNg/qw9ZL7NQqt8HVSf79sVfaQ8X5EaQF9up2qmlUTmL2Vl7FfM17cEPM4BoRUGIYAhILJa5joFsjSvwooqMBDafrTW6Ux7AF9i+uCcqnQKpIj8DuK5ODV1Rt01P+HtHsKGpkCQbnQel3aycIu0OO+RPWBYmVaQK0ItMjAl/an0xWO13nvaajlzE+LDdJddetmsuzhy3fJTKhtSOIMn/yl4UbWIDaI0PJXGVPhYSrSNEACDQSVQ0dM08lCGvworCdicPPWWh95MSvCzcd8beysgD045W7PL/SGrbhwot5Y13za4LmiQfo6bHrEjeqIFaIpAfQTLbg3cD7C1vfccS0avXXmAin0ut033SPy2AOraBpDYqtDAHl/ahtXH6eZn6KKaTV94RXAUEEvZMvxQDwnsLKiir52CU6yWqzIJdkM86viXKAyPIERT0uREJEYowsQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(10070799003)(261223233116899003)(10067099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261102123227099003)(38070700021)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?jsmu121/IvvE7GHii0SoXPpsCpPycwkz2Ddtc8YMhn/1CHlFMkUNAdvxaz?=
 =?iso-8859-1?Q?j++h2/MPRQ2eZpmVOLM5PGrFIvKuhCJt5ZPH6G1kagSO913Snx7nTeWaFa?=
 =?iso-8859-1?Q?kB3nr5If5CW2QP0w+4f/JFf/EaHzDB0+USlA5qK+8D2TlPjLeeJ4BeNnIJ?=
 =?iso-8859-1?Q?t+6AtJdNRHrJsxUyE7dXu5BF14p/NKiXGR/FDexKqLx1/6MN5aBhybGmM8?=
 =?iso-8859-1?Q?IoHpZzp7dKYayWskFn919lhqvlYRxCzTkd7dQpS/puNJOX1toJcgqFOS/I?=
 =?iso-8859-1?Q?Y0XJskjD+wO57Hk/2qPAthuRezEmsFZDfQIkZchGpu7GLuwpT4ibUrwiXI?=
 =?iso-8859-1?Q?mm+o5oNZPqk+5PnGk3EtFtbHCDjmz1aj/N6Db9jePDaaJ96VoODjDrGEAf?=
 =?iso-8859-1?Q?twoGIjBLsP7pzH6+VI8MrWjroXBHn2A2z4n+A2t9sywIPa3wpWX8iXKcVB?=
 =?iso-8859-1?Q?CP3LE8BGCSzVAYT1jJLW7Fg69UFIKhaivY1oRf+09w7lHPNi+O6eUZ1C07?=
 =?iso-8859-1?Q?MxZmw3VSQgMkz7m5l+3xkP7rSSTebE0z1dO9nM8yC5LgJDv09zGvmjihQi?=
 =?iso-8859-1?Q?3r2Fp68WLbzn2NdWppy+6LEUFb1MzRv5zJmLTrkUuRyrZEG/d1daJ7wn8r?=
 =?iso-8859-1?Q?TapCUyxvDZg2O/8BlgvUEc8sexCwhOFQXGR7RvgaZDhLjyLNpSjaJZOidv?=
 =?iso-8859-1?Q?JJ4GQq8qQtdkVJAPcS10ezdBj751ELsuqbYmfudDaqInZm/2BordmKmOVo?=
 =?iso-8859-1?Q?HETosshdWMVwp032wWCC5bKNw1wCfdRTXr29Wyr2lvjGy4bcy15M5SxREd?=
 =?iso-8859-1?Q?lXN7pnwq/uGEuCL75di9Nov/X+ZO8BevYUnWC8NSqajVPdHFmF6kDk235l?=
 =?iso-8859-1?Q?myoSai3rpdG680ukXjqT9yNRAUYH0utuxcQqYb7x+ZjDSm9UtvvdC4HUBY?=
 =?iso-8859-1?Q?zoUoEr9lDwFgrTzbXnyJgl/a78k7BNxakVrFCSfNAFkC+8SoTNfbmOy6Yb?=
 =?iso-8859-1?Q?T1Zd3ZePCyj5R/o7i2dbefVOY0sJdWcKdq3h1xkfHElZbF8I/84T+WDRuH?=
 =?iso-8859-1?Q?6iXKXKJ/o3ILRmQe8Awaew+v01JDLCic0bs2yR71pBwV/tBD/UoF2u39/y?=
 =?iso-8859-1?Q?y3tJKNDuHn2AZ9PM2NelVsuhG9RPcJZKjJHDP/GOB2rJQP/vOrAUKF4si8?=
 =?iso-8859-1?Q?oNjD+2RLFid/VyuKphedQqP7hMNLv6lnsdf1Ee3XLUtimxSD/jjfFLqYX0?=
 =?iso-8859-1?Q?8Gl/4Y1TwfgOtotAAU5znwsmxY3RJ3Sw++RNixas9PIrx9d5IN+bsRyNLs?=
 =?iso-8859-1?Q?aVY0ft+CsvnIR+TeJktb9vlZCqY3bsb1zHUJnIdk9iwfMvNgb0ibzIHoyY?=
 =?iso-8859-1?Q?4JcllbrtUkwYQEAswqpvk4jZvZBZOvTOfkuIiAxMDNnlkVvZXlaO0aPWAB?=
 =?iso-8859-1?Q?1zMhXMT0+6gq1pYYxve1YXYP93v70qMb7U64Us0ymqqa0CbkN8/h4J5jhN?=
 =?iso-8859-1?Q?l6RUpCWRC1wtz7Xe3IkDE5nDZSCNcAP38Gr793uMAZ+c1IY9Ge9tZJHyZY?=
 =?iso-8859-1?Q?o/R4qQtyNPUb1Ph2f+rRBOXdbL0sucAPpMtY2wK921KA3dK4nOyQKFWEqm?=
 =?iso-8859-1?Q?PmYydFfgTlU2Qhk7zH589VREZIZLDyn10JglhGioqhr0orWJmwbtBxJC7Z?=
 =?iso-8859-1?Q?1g402BdVxljGxedEiwUB8vfHI/h79ltdGeYDE5oJVFc6GepL9HNpIcZZvN?=
 =?iso-8859-1?Q?MafSZ3rOmyD8y5rJAKnC40vrVidvEmh/UMnM9YgqZOgZ21QZf3WEMaFrJT?=
 =?iso-8859-1?Q?O6z7KO28ylHwmbET3bjoVkky3WX6OUXx/hA+r5NJywyXW9qGWLFcRLhnmC?=
 =?iso-8859-1?Q?S2?=
x-ms-exchange-antispam-messagedata-1: Ui6DZu55vr5cBBjuOlDFO0a9vSEF9ocyqoE=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: atlr-engineering.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: VE1PR06MB7086.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 67fadfd3-72fa-4f7e-62cf-08df64f31035
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 14:58:42.1266
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ba695f87-644d-4185-a9a0-94d2dfd2f6c9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Uj2yKHrIEGt+wYf31IdUeAxm9BGlPh7lhx1nYzBwMyYDmJSCEWWT8uXzV80dGCVyaURpIvZzL74ExZOopiepl5sA73HS6mEhZjalX4yvsGs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI6PPF1FAC3F7B7

> the audio and modem channels came up as before. I haven't captured a cras=
h=0A=
> or a KASAN report from the old code.=0A=
=0A=
I have one, from a Fairphone 2 (msm8974) on next-20261221 with SLUB=0A=
debug. The modem sends QRTR messages of 2000 to 8000 bytes on IPCRTR,=0A=
which also has an 8 KB fifo:=0A=
=0A=
  BUG kmalloc-4k (Tainted: G    B   W           ): Object corrupt=0A=
  [kmalloc Redzone overwritten] 0xc7379000-0xc7379fff @offset=3D4096. First=
 byte 0x1 instead of 0xcc=0A=
=0A=
With your patch the same test runs three times without a report, and all=0A=
messages arrive intact.=0A=
=0A=
Tested-by: Alexandre Rapaille <arapaille@atlr-engineering.com> # Fairphone =
2=0A=
