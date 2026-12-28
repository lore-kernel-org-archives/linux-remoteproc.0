Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.121
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798469446;
	b=tVDGVpeO5zZSNsnTUhUqpx6PoV/kbxcn75umAg+xBX5ntN99p6LL6f9DWK0palxsHPfm
	 uLcs7XF01GT+OOIuGF3K0r+de0E3LWIdTBju2eZbhGa+R+Pf/6hBLFK07ij65df2P2MrO
	 k1hDUdNFRwAPhBMVCK2UiH/IgsR3jFINP0sw///UgJ1fR6QgSeuZlleV02wAG9WZfpAid
	 ul53ECUA5o7WaWOeFkR0AyYKCDf4L5dJa3FLM9M/CB0k/Cf0jnc3NtnSI4pkdHfY0QzXm
	 rut8fsovo+9NBDBbtGOsqmueMwcJAwvvsQwIm+KsbT6h6XueaWU+BwZ5jFfFfbxoqfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469446;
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
	bh=lv31lwgRxgrdx34f+b6fghVnUvPFMW2/NkxEg5XKwUQ=;
	b=Hh4fJQyBO4cy5QcwH2ITXMCqMUghTi2YOqVZpJ2ADcDTJ4t+nS78n+VNM7Tk0gVjuT4d
	 6V0tHd2MvonINB3LV2OYIvLMriO41IV+Oa8Yp+nc4u3OClPVjzls1fZNyKWLSkkomoo7+
	 pgd+E7YGwLkjISdZfvVcB1ILQzGJH7ViBDEZ+WGs3TdHmSCYKZsfL4rYrKYcI5+nyeMBD
	 T7Y0GAAMLRTR/0pcF0hlBGFOj8gdyrpDlUuW0tLFK8IgYtlsiVWstT6jFYYWsAfSwUhdr
	 ZVT5TzJlokyNGKQwo6rG0QvNNK5aQa3c2u9BGIoqAmAstbp0cWQSIcwqlOpTpHLv3Mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atlr-engineering.com;
	spf=pass smtp.mailfrom=atlr-engineering.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.121
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11023121.outbound.protection.outlook.com [52.101.72.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B85E9606A31F;
	Mon, 28 Dec 2026 14:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B85E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=atlr-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atlr-engineering.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SWwQ4AL3fAHNi1UPwcJz/HDSHnlkvORDqPyt2OqIELNmecBkPYGGlwh/QRKQToBcJCDtG/6XO9i5JCjCUeToKn7RqMEn7vK/ok+S1RVMEEB8y5jFwFv14IYiR3nxZAD9Qy8ej6P8Shxq4Gyvuy+1ihoefLsgSuo7ps8cPtJOBCsiPmAy+Sid1qlz40XdPk6Yrrn1/AsBowgxv13EUYNYn/FORAt8PjHg95qlJWPIeD41wJt5k7p3BiUhyi5xl6dtF8Z/ELvXhDPumqfNpWD0BhfytN7qR7GQCxZRjuuKJwczfHPrEacRIKWvm4QIgou0ibVMXn3Zd6wLlmciAbA29w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lv31lwgRxgrdx34f+b6fghVnUvPFMW2/NkxEg5XKwUQ=;
 b=d4IplHBpXXqPlSagVr4k9Oi160IIJQEW3B1H7gth7TkKIaFpfg/1c7jFqS550yDA+52ii5cIJmKfl9GLsovL26P/Ungliv4WxIeRWznf0Xi5uOOw32SNJmaX/up9JJpF3FJe27ct7bwZjGXv+lxHPondPFoupkv2oc6+KgcKFv5ba4uRqJ7iMxOk8u31i/b4U+WSbwHn+/K7fFRIAhrwUg8OhSaDMHqe4U4i0AHqN08g79f7PxnVdo2RjQcA+r+lz1hZbaRjDt339sQ9GqnbMRWScvNVPpkhcCNJPxKxgQGGiOHmUrz++B91G/wCZrHTtYiZAnDT8hjoXNxWvSTFxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=atlr-engineering.com; dmarc=pass action=none
 header.from=atlr-engineering.com; dkim=pass header.d=atlr-engineering.com;
 arc=none
Received: from VE1PR06MB7086.eurprd06.prod.outlook.com (2603:10a6:800:1b1::24)
 by AS8PR06MB8242.eurprd06.prod.outlook.com with HTTP via P2P; Mon, 28 Dec
 2026 14:50:41 +0000
Received: from VE1PR06MB7086.eurprd06.prod.outlook.com
 ([fe80::a84:ce4c:fbd1:4704]) by VE1PR06MB7086.eurprd06.prod.outlook.com
 ([fe80::a84:ce4c:fbd1:4704%5]) with mapi id 15.21.0755.012; Mon, 28 Dec 2026
 14:50:41 +0000
From: Alexandre Rapaille <arapaille@atlr-engineering.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "linux-remoteproc@vger.kernel.org" <linux-remoteproc@vger.kernel.org>,
	"linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>, Bjorn
 Andersson <andersson@kernel.org>, "mathieu.poirier@linaro.org"
	<mathieu.poirier@linaro.org>
Subject: RE: [PATCH 4/4] rpmsg: qcom_smd: Receive packets larger than the fifo
Thread-Topic: [PATCH 4/4] rpmsg: qcom_smd: Receive packets larger than the
 fifo
Thread-Index: AQHdltbuv8wrVfUMAkmOpk5glHbs+bdyg9wAgAADuTU=
Date: Mon, 28 Dec 2026 14:50:40 +0000
Message-ID:
 <VE1PR06MB7086B45A5C50B215E59D3F548522A@VE1PR06MB7086.eurprd06.prod.outlook.com>
References:
 <20261228-smd-rx-fixes-send-v1-0-fe09cb9bc14d@atlr-engineering.com>
 <20261228-smd-rx-fixes-send-v1-4-fe09cb9bc14d@atlr-engineering.com>
 <sashiko-outbox-290540@kernel.org>
In-Reply-To: <sashiko-outbox-290540@kernel.org>
Accept-Language: fr-FR, en-US
Content-Language: fr-FR
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=atlr-engineering.com;
x-ms-traffictypediagnostic: VE1PR06MB7086:EE_|AS8PR06MB8242:EE_
x-ms-publictraffictype: Email
client-request-id: ed444481-8b3e-40cc-b8de-5402348f1649
request-id: 38f74d01-f368-420f-9be3-08df64f1f161
x-ms-office365-filtering-correlation-id: 38f74d01-f368-420f-9be3-08df64f1f161
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|10070799003|1800799024|376014|366016|23010399003|261223233116899003|22082099003|18002099003|38070700021|10067099003|261022105027099003|261009223027099003|261026140227099003|261028144727099003|261026121527099003|56012099006|4143699003;
x-microsoft-antispam-message-info:
 fSqSMk5oLpSl+tf8R05vSR1zMg+u/hVaxbhlG11VQhFGIwU4KHpQtgDTOiWbxm21rxreaFl0fweEf93kkLlwKQYKP7YGvPxNfrCdtQv7IVxFkgK/7TfPrLEYkwc2zyjRcda314fx4ob9iRDNvCd5AOBChAYcnUllvXYjPn29k4cylB0XpAICnzaeum+gx4YRGLkZZQYmqNsBLaFpJPNt1Y3iT3IYbfxuuQytuCS+D8RepvlT9kc9POO0pu1RrI31KAsagggBk4ijTRHHB0QsRnUsoZadKXqZU1YREk3DS8O13w8RReDAUdN4Gc1zHRukQmuR2mf+NGoWYggK9BUpNIzV3vjJKP427zdevhwHu7YjbEJHd/+aQzZ6SfCM8tnAEHdXlg4HBwK/1MrbO7/OQregp5qXWXN9vFMazV6RlRR+/JbG2EIKWeN1sTopgnZGLKiNog4SoCRYKOR29Jo9xE6LqWAiepCECb9/AR/HI3scV82WZ+II9+9Mup5UFxWAB2SyMHnfDGfNgGmPMemSW19sd+qKywiiY+ubU8kLSa/DTLuQM4/nFsOfUpnBBYnRpxrxgQMD6O3JiKRwYcPGeIEIQG0VncLUBgRqQ3kr9u/016GyKU2QXjzzpiMxlQeC/Xx61NwmKRT7ZrS0JeLTH0+hFWu0LO7eHHLjqjulpFdAVh2ipEuQ/dA7YUVrbfajd6PGIBEy9gU6CBRiKDqBwczGAeUn1I4wOmGbuygvwt0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(1800799024)(376014)(366016)(23010399003)(261223233116899003)(22082099003)(18002099003)(38070700021)(10067099003)(261022105027099003)(261009223027099003)(261026140227099003)(261028144727099003)(261026121527099003)(56012099006)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?K6guatZEl4Ct9rk66q3CplAlz4JQiQf29q7I1aIn6Pr2ZrrMXZZbe7An9D?=
 =?iso-8859-1?Q?S9F1kewAx/OFPtIXsS9I0rI9oT52VgXomMAxk+9yWn4ZJe90ZEhb0dgyoS?=
 =?iso-8859-1?Q?jfm/hY2QGUpUELJB5JRzhVZxth4R5ouxMRkQuO93TQhhs8N/HJpBot39Uc?=
 =?iso-8859-1?Q?NVAlC+BHJNXxuBRSG6wAj+HbgkFeJDseHTAlSGBlsYIT7q5Rx6o+PY3618?=
 =?iso-8859-1?Q?/OXN5E81ofJFxBT2XLpdIifqSeSi0kTS7Nc/oZjxGHBv0gjhbHSLqiM1/7?=
 =?iso-8859-1?Q?hNI0qvIYngqzEZT2Szh3CgMnMc/7gadsApD67DGs4+wCiNOQEdylpm1MOV?=
 =?iso-8859-1?Q?bSB1mIGjWFyov219W/ryfOYS6T/aIZQfimFX/u9JzOmiZ2Fj0t0abZ8Uoh?=
 =?iso-8859-1?Q?uNqmPSew0D7G24teEgrNlB/AgxVfK+QG9YOZ3whUG9G9ZyxHrdVyPKetM+?=
 =?iso-8859-1?Q?CNXQa9cCDQ5l6lJ7XVaqxY37l3a3Pt3H0/tVRLIavj9VNF1YUo1OFWXQgF?=
 =?iso-8859-1?Q?jBn9RZYS3Zmp4YIsyB8O/XPn7hwRGhFGOS9HdX8YAn4n3Eg1DsMAUsqFhk?=
 =?iso-8859-1?Q?zBVyOMGFGISuUMX+T1pPz0tys5R7co/SJE+23I/CFV17r7yafwmpqcQ5Qc?=
 =?iso-8859-1?Q?+jxtYr5D6pHcRF/276Ohn/YG/N3BxEk4RHHK+X0c275MghtIVB9JtkuLc7?=
 =?iso-8859-1?Q?oysp357udh6enKkXYwvra63IjFmi27ouUfDe3n+Oi5hwQWsYXlcvW/R7mb?=
 =?iso-8859-1?Q?jRTktVwho02KBBIy9p1AHc6pPFIAyDuhTg1O0zOw0liG10OrvWjkMdiJ34?=
 =?iso-8859-1?Q?DFJ8de9qbv69s55GWTXTaqYrAoAnCGaMWiujsOdTLGugrOS5KDN3A7TbKn?=
 =?iso-8859-1?Q?DsiWDKW93vMDNErvexip8wDL/W/5OThGa2CePwwY4f1iewMjRWXWnf1aYw?=
 =?iso-8859-1?Q?dAuw7hfG+Om0EQfyYEY9qo028sg50bGPmfQIUAujDC9DuIEMYF7r+bNTk/?=
 =?iso-8859-1?Q?MWlJgl709WCweLKGqG1rv9XWdrbUw17yLKwQ2Dqug8NdLQ8TjC5Gpyu2lU?=
 =?iso-8859-1?Q?+30mryfYgsCZtqnTwdn1cKl8mk1D0RRKb6oGgR26yMK/+QIUhZTevXbKpQ?=
 =?iso-8859-1?Q?xi+VPW7s2xiPQP2Pmkg3LSCDRt7lndM4/ncuPh8/LVnOm0km0rDokYb5sq?=
 =?iso-8859-1?Q?GDLoyzn+YkS6RQeR1TKC7VlAZh9BXdIZPmxfe8ZEJdTPe84Lht8cYrY14J?=
 =?iso-8859-1?Q?WvfVluGaG/ZTQshDflku+ytY7AfYu+tNODhpqjt4ZRAzI8AfBtL8pAjyWa?=
 =?iso-8859-1?Q?w4GEEWg7sLIE/PrXGNpzi4zaRVCIDLcvZRaKRz0gthhTrPJkRdYtqd0HGT?=
 =?iso-8859-1?Q?hud8LW+tzYBuLUIEIleVHrJoCH8q+nQoZ14W1pkIyMsfgOZ+Ml4ci+uqgG?=
 =?iso-8859-1?Q?u5JtUc1SwE1YGtRESxHDolgoqVsoA4ynAMO4yl297ctL6ioh1s8KBlBbFs?=
 =?iso-8859-1?Q?8LVjGDprIIRDNE/TbdlD113bwR3wCEo+SoXfUPCarUWd8UKGPAEsVmQMlQ?=
 =?iso-8859-1?Q?C0JO5gqPeD2osRD4LSN3scvbMDFjQ4dwcJyvUR1YeEm27LVEdwYM+f/wUl?=
 =?iso-8859-1?Q?rOoY2/DX1Niy+mxaVRzRBwE8ic1TCcJuz/3iIPdTcIZSIWgY4vgNuxT9Ut?=
 =?iso-8859-1?Q?cQpEgNiDOshibw8NyeGA+VlCnfNicMHKYiqK40AFDR5Xpkw8qdbLzw3cgZ?=
 =?iso-8859-1?Q?76sGCbAizM+10m/4vLnt46eCAjI90PVOIt4wg757BmMGGl4VUYeXdfukuq?=
 =?iso-8859-1?Q?okuACsbzNQvwgY8SM5ppMGqnVAyvHwvCshsCy7pv88QZ707nswDp7Revto?=
 =?iso-8859-1?Q?rF?=
x-ms-exchange-antispam-messagedata-1:
 DK+jUmXEOwxIyd0lbKUC4ybw3AJ/Zz9qjrUA0ZUyaMig92KjGfDBGg3o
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 38f74d01-f368-420f-9be3-08df64f1f161
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 14:50:40.9441
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ba695f87-644d-4185-a9a0-94d2dfd2f6c9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: b5l+cZrUnUTeq3Zbd8QTuCGbCfh4d13xlmdxvX8KJO3MgBwczaMupidpQ9heaAMztDjG7BRDmBRo+WYxXgFhasHr4yH7DhSQ9F0gsA1sUZo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR06MB8242

> Can channel->fifo_size - sizeof(u32) underflow here?=0A=
=0A=
The remote sets the fifo size, I don't see this happen in practice.=0A=
=0A=
> Should channel->pkt_size be bounded before passing it to kmalloc() here?=
=0A=
=0A=
Only a corrupt size gets that large. With the size forced to 2 GiB the=0A=
allocation fails and the packet is dropped.=0A=
=0A=
> Can an unaligned len corrupt the stream and leak uninitialized heap bytes=
=0A=
> on word-aligned channels?=0A=
=0A=
qcom_smd_channel_recv_single() has the same problem today when a packet=0A=
wraps. I have not tested this one.=0A=
=0A=
> Can a negative return from ept->cb() pin pkt_buf and stall the channel?=
=0A=
=0A=
Tested on the Fairphone 2 by returning -ENOMEM for up to 200 packets in=0A=
the middle of a stream. All packets still arrive. A refused packet is=0A=
passed on at the next interrupt, as in qcom_smd_channel_recv_single().=0A=
=0A=
> Does checking qcom_smd_channel_pkt_is_large() before avail >=3D=0A=
> channel->pkt_size unnecessarily demote near-FIFO packets off the fast=0A=
> path?=0A=
=0A=
Right, I'll change that in v2.=0A=
