Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.109
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798470103;
	b=moPmi6RGFYpLnBDRFo71md+LOjYxUpJ2OWDSWrO1SHyI+Wlvfho9QNveKg7QFJgnCXTB
	 mbKiPleLu7n03HnCaieqhDmV/RgPv5OO0q77A164sl0Gzu1W3NLmxLoUdbHtqTf2jT0yo
	 IDfoAeytXaJ8LnIejxhd9bAMUVuu8PIEj7Q+QPp5JFmNbMLzrVg1SaeMK5ApF1yJ2wSZ+
	 I0aL879lT3hUo7ax9x01bgkGQ3imaeVqUujwqBOLeGDCsBw4PS3HLvuopN+NAVZwI+i/r
	 LoRMLLuDLY0ux8SdYDXsc72/Bv9fLHoK7fidH3DCTAMnJuT1/ZWj3XO2Z7YdcDYtY2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798470103;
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
	bh=yGowbCh+yoaV0nnEcuDW1pdcS6TwTOysYlv7CT5Qjpk=;
	b=sxfRSMw+0nKNgYCKesKFOMxyPLiOqbt4yv15JG1CuhlpF4KCs52GYe5nZmEgC7vMSok3
	 zZ+LoUL4s3gHDBSu0/Irutp/5QBE4Vtfv9+GTh3EdcCsq15+8lQLE/8ZdfuHSBWuP/FfX
	 Q61yNmuTtReazgcAqeLTJSCqfokzApMsuNuxx5GXlKJxV1L6EWg22DbzIIX4jwJE7jNdy
	 b5pe8Y00+037S+jmIvjK9TQq7KiGNx936WH8HZzJGU9sbj5LVGj5x0gtOrTUcZKt3eEn/
	 YgzgK6mPu+X8/PLAnbioQKDvY1o+RKyetH3XQsmdTAAQURHJdJmEARd6yUnutYXvGqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atlr-engineering.com;
	spf=pass smtp.mailfrom=atlr-engineering.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.109
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11020109.outbound.protection.outlook.com [52.101.84.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD45606A682;
	Mon, 28 Dec 2026 15:01:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CD45606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=atlr-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atlr-engineering.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yJaxEcdAHv6UWE3/5jpH2DhPV91wqL99XeTDxS4bDO8O9Wee5U+uUZQmg++itgLPKAzB78ccG6ODV3HDjPxCOG0c/yrh9ao4CUvd+Rrsp4xRbuxj4WMe4CVu/Rsk9qCqcwth3uqbHTYnn5I3rxkUn1GqRODT+Gs07tk3n33SvsB7UMWlAPUWadyUgH1aI9ryao9X1GX8Tp27ZWQNS2Ffae2uphXJaiIjpuSp2e3UI9qlo0/s6s3zs2PwPPia1Pl1sYseAC7UnisBVAQ7tryaPIKwJ+W9HIdrke9GNvWbIBHUrMFo0LFnyB4vk+WMdAJzT1Iu0KklSj2PoI5Wmc3slQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yGowbCh+yoaV0nnEcuDW1pdcS6TwTOysYlv7CT5Qjpk=;
 b=wtGqsI1NeSrsgyG+NxvYl8t+/KoNCh9F9HnBNrnZxMZ2I/cRSxgtJPy5gXY3RIokq0IU9cOhyAj7EzUsffYqNQ9IUNntCUDVqot4mYxvZurHuJ+lzFQf8VHMvzU31ApVQHGRoRva5M6QIpCzU9lSmWWpprzSgP7BfMcMz4CjAoAae5Byu3ZLhPvcuyu0WmbNAa7hw4kKuT6jc5gG95j0jME6cfFDO0RoviNYuov+QawjXpfxLlvttrHDzRnR6uR7MTB4BilBl2LE+Bm3sCJlLRPOD0VW+q9MmqMxmmz2eeBCASVUkHLXKnH2+le4DNlZ1Tu5p4YWfUxi+22ykXMMgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=atlr-engineering.com; dmarc=pass action=none
 header.from=atlr-engineering.com; dkim=pass header.d=atlr-engineering.com;
 arc=none
Received: from VE1PR06MB7086.eurprd06.prod.outlook.com (2603:10a6:800:1b1::24)
 by DB9PR06MB11254.eurprd06.prod.outlook.com with HTTP via P2P; Mon, 28 Dec
 2026 15:01:38 +0000
Received: from VE1PR06MB7086.eurprd06.prod.outlook.com
 ([fe80::a84:ce4c:fbd1:4704]) by VE1PR06MB7086.eurprd06.prod.outlook.com
 ([fe80::a84:ce4c:fbd1:4704%5]) with mapi id 15.21.0755.012; Mon, 28 Dec 2026
 15:01:37 +0000
From: Alexandre Rapaille <arapaille@atlr-engineering.com>
To: Olivier Pinard <olivierpinard92@gmail.com>
CC: Bjorn Andersson <andersson@kernel.org>, Mathieu Poirier
	<mathieu.poirier@linaro.org>, Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Stephan Gerhold <stephan@gerhold.net>, "linux-remoteproc@vger.kernel.org"
	<linux-remoteproc@vger.kernel.org>, "linux-arm-msm@vger.kernel.org"
	<linux-arm-msm@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH 0/4] rpmsg: qcom_smd: Fix GPS stalls on the Fairphone 2
Thread-Topic: [PATCH 0/4] rpmsg: qcom_smd: Fix GPS stalls on the Fairphone 2
Thread-Index: AQHdltbtCrLAD8ekD0W0xGS1SlNX7bdyiHCAgAACU6A=
Date: Mon, 28 Dec 2026 15:01:37 +0000
Message-ID:
 <VE1PR06MB708658D90F034935AFA0D7718522A@VE1PR06MB7086.eurprd06.prod.outlook.com>
References:
 <20261228-smd-rx-fixes-send-v1-0-fe09cb9bc14d@atlr-engineering.com>
 <2f9e48cf-235e-42c0-b377-9f7194ccb52e@gmail.com>
In-Reply-To: <2f9e48cf-235e-42c0-b377-9f7194ccb52e@gmail.com>
Accept-Language: fr-FR, en-US
Content-Language: fr-FR
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=atlr-engineering.com;
x-ms-traffictypediagnostic: VE1PR06MB7086:EE_|DB9PR06MB11254:EE_
x-ms-publictraffictype: Email
client-request-id: 780df48b-cf9d-40a7-8eff-d6cde7f7473e
request-id: f7367e0b-85a8-4e73-e4cf-08df64f378f6
x-ms-office365-filtering-correlation-id: f7367e0b-85a8-4e73-e4cf-08df64f378f6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|261223233116899003|366016|376014|1800799024|10070799003|56012099006|4143699003|261009223027099003|38070700021|18002099003|22082099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info:
 RemLbjxf10u3l+mjQievLr6AxtW0IFqGBRTW6hIg0DwkZAzd8Z4n7roPxvl7PS/Snx9HvJSJxmjorVOlPskLdgaYs3uz0JXJqFn9Ogt2T4tGB3wON+bZDNVuaSvfj9iDufBoiN2l7fB08CJpnAUnh7khqsthuWfEmUhTdD/44RjNxMTW8aX5DBOQp9lN6/KGehqD2ZeK6tvo2vD+/1xan3Y4oogkqyVURgQmdVadaIkLHS6Zejzag+3ZGoD4r1VldggIUsG/vSLd0XKdpmO1MGK6DWdri7trfgqTmYvd2EErxsqhqm+x72QshlcDFUF8JLb0Pv2xGVPAwmTMbnUWKCNcnRncKoYUeW/o+pVJ6VlZu21xhJ19exWVivu58sBWVvUVp5mJrT/mIBC6jXiof500N40HHcpoLibo75B92MxqMuGCma+6qZ7FxTnX6/hkmnAjDKDABf7gaAxVKkuP0mANHBzskAnS0P+ghZb+wpYuUUvmPCpb6jLEr3uMu4ooxYCkQKJbR6QBAsvACAm3lq9LVibV7nLDedG4Hq3U0UbZVk6GuwQVR4iw7yd0dq3wCRK9Zeso8ze0V4ZJZ9aC8Qx4AiPXUIhTV67RzOhhnPaPCLAmw71TCip/+0y+sCPYz6HYEPGsyunOa/VLIJ5ZbNaly/lzjyWyV2ihV/OE0Wk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(261223233116899003)(366016)(376014)(1800799024)(10070799003)(56012099006)(4143699003)(261009223027099003)(38070700021)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?4swJ534FGPyWfoVXHRrE4yrXiFqayvZRtT+v0O0heNVvEXArmjCVxJX8Fu?=
 =?iso-8859-1?Q?ugiB5FcwBOYwEQZdLBcEMTURX+Rqit4KNi89gCjM51y2sncoMmq93Irjeo?=
 =?iso-8859-1?Q?EB5OFZ1RVCw0j9b8LNgROp1IfpHgDdTVwOOvoDYdMf2FSTJ8oJBnmr4LL1?=
 =?iso-8859-1?Q?Y4kbv5Od73V0xZEk4yHF8h5l+Xs4XdP8G+39Zl/6XWMFXtD9lBiZj3hZq1?=
 =?iso-8859-1?Q?THdCSrxFU+XbM9pjJLAvG9Pk2MXN41BfbCmOegSH1xnmQTIbiAbGTfoE/C?=
 =?iso-8859-1?Q?6jqqAS/JENBRcJmSsmLhSiShNnAgGaarxyOwFiaRaDIu3dP2TWtsOQ850/?=
 =?iso-8859-1?Q?LAVSSKB36oOxhiRX9zb39+Hldnfv2qaQejwdWYeulKsZZhXr1y6YXBGfOy?=
 =?iso-8859-1?Q?iBKZnqpT3S0OEwm/4Kf4wURBh9GjVfKCRvzsIyBhU3HGIIAjM4kxIg7O6d?=
 =?iso-8859-1?Q?0455LbopP7n6OXtBbMut+KukDUBGk4NOYbaIsZRr0evfb/k+4xrQkCLspZ?=
 =?iso-8859-1?Q?kllVBq1shYqCJl+0NkTf7jhHf59v3OToey9LYSxcC0ekx8q8MS41BxzxrQ?=
 =?iso-8859-1?Q?PsaR/hbW+8PMjUAd9xo6bd5jzWTUduMp2DF5fsHWaWC8O6srMFvTmy3uSt?=
 =?iso-8859-1?Q?x+ExFRqFvecPNDZgF8Mv49f5cC6D0wVEcqJGGVJDwoPKnSK9GFk7nyx+9N?=
 =?iso-8859-1?Q?QmX/suiMMDdBzTjY6qg5AoWwTmMJgxck4l6akUFrNkyt/jdbqYJcFrf376?=
 =?iso-8859-1?Q?JwO68TZnuIEc7slplh7ZP3AGDtuA+SeTBc3EzUnC7A+NsR4Gs2cZX1B/UE?=
 =?iso-8859-1?Q?3mhRDaU+/bFEZWXxFvbF6B6QhKWEanvG73xYRwPPGO7nr9drHFHpLd7tfF?=
 =?iso-8859-1?Q?I8ZpMBGJ+2ooh7y6ck1PseI312uh9J6zltnwUuXHgVEEvh46HxUoOgxZvp?=
 =?iso-8859-1?Q?y6KkIHop12GY5F4MxfQLyJYDXXST7dsI/vUVk2Kz73M2xvmR+27kxk6hWa?=
 =?iso-8859-1?Q?zilKb+0U84H3GPV6NXl0aP/nKfonG2JrGQDryK3OIy+a12+1OSHrEFnwLx?=
 =?iso-8859-1?Q?MCtcwOubxYybp1xyGVDUYYSUQdwgcXosaJnFE+QmRKc6ck9rnMozzraKW0?=
 =?iso-8859-1?Q?MBAlDvlExaO08ywpnfVf2AOqPSd1PTsjnJnIAlUJe7+IKz6jnccgqZWTvn?=
 =?iso-8859-1?Q?7c3mBhatUDfQfVhsOuTW7CIIdM0/CQubYER/MP4qYTLldj+YXD+ZE2jeLQ?=
 =?iso-8859-1?Q?J+74KKL4OMjIds6CkJcA8Wc2Xp3xlyn7uw4RKCpBx+xR2JBtfxbFHTaRel?=
 =?iso-8859-1?Q?rF+zBhF6jB1Fwy09vzhxeg/PcD910Vu1Wl6aJxaiL8ZL0MsUcseQH9nPnh?=
 =?iso-8859-1?Q?MVc7gzmcLbTeipL6J46XmclOBuRld8NOUJN4q9N5iRdg3gK4jgjhOFVZll?=
 =?iso-8859-1?Q?L6nKVHOdGr9MTCAgbNKpguChxEu3PlCGJF5yFhksjzxWPlgWPSJSFV84dp?=
 =?iso-8859-1?Q?VYGPt33K79Aql7qm3H1VC00/nG74yobGVjDerDkmdzN67t4LKS0bY6HXbm?=
 =?iso-8859-1?Q?LWLe0Hw8XUIF41kWevJApn/+R1OAda+lTPfiQyANfSD3PpM7zMDOqv6jTK?=
 =?iso-8859-1?Q?HyACrBJoiZYWaNTcUJ9Wl8fh2vGc0SXS9mkW84uE39bf/Uk0to8efxCd+9?=
 =?iso-8859-1?Q?OOJk2VyekSpLNpuHgxudchRPud1V6Eq9lVWhLBlcTvm7+4jk4MATzA6PLN?=
 =?iso-8859-1?Q?nJFGwSXic/mMJRdZlMrySp4EnxYNdrI1LqahqcQL19jiRHYlGbkHCKjK1p?=
 =?iso-8859-1?Q?QkCsFMQ/PDhhXTbeLw55Nc96RbzVa26VRxBpp4e6O2fk2y0VDCDJoG9UWZ?=
 =?iso-8859-1?Q?Tf?=
x-ms-exchange-antispam-messagedata-1: WS60dkpgcuuV4kHvhUTWYkGLF6y5eh6HwLY=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: f7367e0b-85a8-4e73-e4cf-08df64f378f6
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 15:01:37.8875
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ba695f87-644d-4185-a9a0-94d2dfd2f6c9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Akik5TXc4KqC9kml9GM7kw3el1y8QtWfSK7/rBlcKGKPAF+TN6OLOiAUzohuV4xMh/wylieKP6uAyqgdIMVI/RubNUKK93fV8jSzBsapi58=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR06MB11254

> I can also try your series on the S5. I can't test GPS there, but patch 2=
=0A=
> changes the handshake for the RPM channel too, so I would run repeated=0A=
> reboots with it. I will reply with the results.=0A=
=0A=
That would help a lot, thanks.=0A=
=0A=
My tests also had this patch applied, I should have said so in the cover=0A=
letter. Without it my Fairphone 2 resets when it talks to the RPM:=0A=
=0A=
https://lore.kernel.org/r/20261218-smem-msgram-device-v1-1-7866eb6a692d@atl=
r-engineering.com=0A=
=0A=
It may be worth trying on the S5 for your boot problem too.=0A=
=0A=
> will conflict, but it does not fix the same problem. I plan to post it in=
=0A=
> February and will rebase it on your series.=0A=
=0A=
Fine for me. I can test it on the Fairphone 2 when you post it.=0A=
