Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.95
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796220119;
	b=c56RzJ7nhpvVWyJCTf7MZ7KUYjh9Ztx1dooTkaJm13wiKP1zwVTVfNKbJg4xkdeBiUx2
	 kHK1GvaVAUKz8RQCYuPMSzptimcHxNMkysQLwJECJBYoMjovlQld3rqRh73oiniEjty3O
	 yA6XmOKOZeN7TLXqjX+mnN09hjc+1/J3woICw+7Q6ou2wtnOLeKoxqhHQBs4A8kjncnkW
	 qYx74jKjsfMSldFi5yQJ1j2ex2VDQ/So5P4sGlH1h9R1OD9X3GtJ5b1a5m5mcH0Oqgbx2
	 605e8BK87p+6bz1YwDkDTvrPoYyRkvR20a2WkEl69ahO08vUZKPbr8vKMCFL08e4YGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220119;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=CyCIw92FVukxPsypoZ1hBC290jGd/IUN0CsLBKXnk+M=;
	b=PFDju+R9U+xq3ZYjUlhB8DuEDxif4Y4jD7AkTr2by9brgEydu4Vg9TmoW6tPs20c9JUR
	 hA5hYLkPj9dR2muAyQ6NYy0u4ID5WJXwSP8h1yi2c7w5BGZPRzLZl22k5lS61iY7LlTjX
	 7uSbOPL9/dJFQUwevMvcfhoYuCIGlZwz8V+I2JWVHK8j+2hoK4RW9UniLlxW81HJ+fyhr
	 vJFPJ26sKpVgWzg//Emj8Q07VCFGbPYYhTQw9IW4q9oXiogIVRMeCE5j8B4ej+b0nuNFD
	 ob8t/B28ut9QeSCZ+buY8HDUcG2lCIrPZPPFQmJ5UZ2DbR172K8PtoQDrHeRVVOSa1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atlr-engineering.com;
	spf=pass smtp.mailfrom=atlr-engineering.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.95
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11022095.outbound.protection.outlook.com [52.101.66.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F87606A31A;
	Wed,  2 Dec 2026 14:01:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47F87606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=atlr-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atlr-engineering.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZLuoup/wDgAtViE6qZujs3KKEc4gCmyCtqxvklX0XahIYtrKPF5LiO2A9vUjGbsZRh/U/q2vDOQS+NGZMlHviAJk8M7zoGtj0MZOdl1tLoq96X6HxPCeB2owdyyBCnQ3ELsotu0IdnKcjjYYFC2mGbxJBn8I9ZNa5yuHbSZqkm+scLzaxRUFva+Yu3nCV6rUgGnwYdQPSbBwL7E3l5zJHzkmjaHL/VJsCwIJGevGMF/jfoG2y2C1JTOPwZScncKZ+Uwdq9cNuZ0QjtynaIhKI5wZNZbrKpK0iv5xItdoxp+hhW60DUvMCuDBhxmKo3aI/jWMuX/eA2BywedzU3Q1Tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CyCIw92FVukxPsypoZ1hBC290jGd/IUN0CsLBKXnk+M=;
 b=dFqIRQ5YaIoU4Af+cSXI28I3w9EzxyLih/ZC5DuGmwbtFyrw3+ySlLJ9Vv2IRrPz+pVL1lH5mQb39EBP16PzhhcxSXlKgbDYLH+t2W5mYh4FUXT/Nc21E8Fly/IxZfNMyRMeyj04RV3T1WvNOgNjpAH4E18XKV7smB3OEwDvKJpZgZzfFYnQ6faT4ILn9azsuYJPDh7Rlg28BL9KXKzPhgA7R+5kd3ppmy/i3UycuK5NEMqwg9u/WI80OLj141s81D+Y+dKLihZyDqiKOaOMcDfbFqUt7pdiMoU2ntHpLy8bnz0KnCuGyJstWmmZy7aoRXmkZ3RnjdeRtp0ZVQ5CbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=atlr-engineering.com; dmarc=pass action=none
 header.from=atlr-engineering.com; dkim=pass header.d=atlr-engineering.com;
 arc=none
Received: from VE1PR06MB7086.eurprd06.prod.outlook.com (2603:10a6:800:1b1::24)
 by GV4PR06MB251283.eurprd06.prod.outlook.com (2603:10a6:150:40d::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 14:01:54 +0000
Received: from VE1PR06MB7086.eurprd06.prod.outlook.com
 ([fe80::a84:ce4c:fbd1:4704]) by VE1PR06MB7086.eurprd06.prod.outlook.com
 ([fe80::a84:ce4c:fbd1:4704%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 14:01:54 +0000
From: Alexandre Rapaille <arapaille@atlr-engineering.com>
To: Luca Weiss <luca.weiss@fairphone.com>, Bjorn Andersson
	<andersson@kernel.org>, Mathieu Poirier <mathieu.poirier@linaro.org>, Val
 Packett <val@packett.cool>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>, Luca Weiss <luca@lucaweiss.eu>, Alexandre
 Messier <alex@me.ssier.org>
CC: "linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>,
	"linux-remoteproc@vger.kernel.org" <linux-remoteproc@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, Alexandre Messier
	<alex@me.ssier.org>
Subject: RE: [PATCH 2/2] ARM: dts: qcom: msm8974: Use pronto-v1 for the WCNSS
 remoteproc
Thread-Topic: [PATCH 2/2] ARM: dts: qcom: msm8974: Use pronto-v1 for the WCNSS
 remoteproc
Thread-Index: AQHdgmP2eQpBVB9oF0CP9CFsNytXf7dJxFyAgAABods=
Date: Wed, 2 Dec 2026 14:01:54 +0000
Message-ID:
 <VE1PR06MB70865A935F5ACBBA38E8B898854C2@VE1PR06MB7086.eurprd06.prod.outlook.com>
References: <20261202-pronto-v1-send-v1-0-dff86afc652f@atlr-engineering.com>
 <20261202-pronto-v1-send-v1-2-dff86afc652f@atlr-engineering.com>
 <DNAAPX3EDXIR.Q7P93NE9DLP0@fairphone.com>
In-Reply-To: <DNAAPX3EDXIR.Q7P93NE9DLP0@fairphone.com>
Accept-Language: fr-FR, en-US
Content-Language: fr-FR
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=atlr-engineering.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: VE1PR06MB7086:EE_|GV4PR06MB251283:EE_
x-ms-office365-filtering-correlation-id: 9544cd4b-1aee-4d7d-70d9-08df507cd22b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|10070799003|1800799024|366016|376014|7416014|921020|38070700021|10067099003|56012099006|260925021311599003|260925022911599003|260925021911599003|261028144727099003|261022105027099003|261026140227099003|261009223027099003|22082099003|18002099003|4143699003;
x-microsoft-antispam-message-info:
 KqYWICkl9kBGHLZW+S+vG6Fp2ZsVR9eAMOscGBlbOFXcZ8x5esX9YAtRQRmtAU7ZBUgnbeoyLxeL2B/5AN9fyuFIyWsugrrT6a3an+O5s/AIAnizSqZ/oHdPsHRsEIDioaP/poo5SyuuKHELoPHrF0sOyCdqEme6IMK3TiBUR78iYSJxXhj6ukZj3/8e4rnYu+jDBgs3ZG+FwqvEfksaV6pyq+I86CKP5+HyPDSCLH724w8pHv8B4KBEMysHZjUqSfi8yiQe4fsxLnBl+Iz4+TDk1ZoqkbqYpsyRRoES5gmzgOCuO0IxFGDsY/gAv7aFNIe6TBiUxZR2BmkOIVd5c/bNRvK0QlCdaoCRV8LlJiJhGhU0+zthhYqEGyCBfZJoTI6uP2N8qTJ0IVqLUa2iXS+7ggtTHswvSfsks6yh0gbuPItvr/Q1Plzc0C4VZ2BLpkj/Pq5UTftcC5B54ktuL+1y+oeRhvDV/P9Ttu2sQVNQ3Wr9NISuYniwdfhkp9sTpqsi2FhqWZSEvcMRrEckXsiXb2MPHD806k3TPpIOk/liAUQNC8/2A5FpdZaMKD2bQ4TA1BQIgBZTwBqSEy/pew3dBV8WNruypi89qWniZexSwsIcIBi0dV2xJykZHFCuLYyHczeCnB5tnilO+Hsf70DHd2gEBcidW/ssMq24O8IedyViiSLoAVrmJXk+F0IdtHnq6sWSDoEJVsOxAWD0vNSqTpkz4mbjctJ7aXceMdX/d76eaD6/ERYYUekaUwcU
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:VE1PR06MB7086.eurprd06.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(10070799003)(1800799024)(366016)(376014)(7416014)(921020)(38070700021)(10067099003)(56012099006)(260925021311599003)(260925022911599003)(260925021911599003)(261028144727099003)(261022105027099003)(261026140227099003)(261009223027099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?ATbgXQh5WsK11Z/QMcTsLWI/qQ/ywzHodV4l+C0mmecuQpjV6mX3hpMukv?=
 =?iso-8859-1?Q?iYjJLqzdLOLaDqjktevpKiivPxvra49mXfkdt7+Heh8LmMaHJttRwxc26I?=
 =?iso-8859-1?Q?0s+M1/ALKDzCy1WoowOdXMvZ5EZGFo6xMHpRTmDNdyNkyhHlG3f8Ek3DrA?=
 =?iso-8859-1?Q?chsKQDaHjKR67cGuk/Y5SC2VDcgPJiwnYn6RO1HUQIZ8PHrU6j8lfwbhpW?=
 =?iso-8859-1?Q?CtK/2W0oLQEm+eBeh1J6IlZ1Zu84LJSnC1jIy+TtVIrJ0wAAeJIDdGilHp?=
 =?iso-8859-1?Q?l+QWqq/4eJ7x/Tm6rUNxrAhxIc4z03GCZpnPuV4a+tF07u6aIYmwzq/pad?=
 =?iso-8859-1?Q?vvPxU1xl+1zKbHuNCDVe7FRDWBSVvt0pgSW/d9+uagjsxNWgV+bRKNdjuI?=
 =?iso-8859-1?Q?s54yVlGk/iRTy6Wu087UDyr0zVI2z82USNT/uiYG/lIrGGlPawlRqmjgfQ?=
 =?iso-8859-1?Q?FehX4Dqx+hYSNF0dsOj8+naxWs/MaaPz0AIkRSxlUrwUFvVhgu1Ygb5Y5j?=
 =?iso-8859-1?Q?X6LIohGmse7BNNR6ZevZZV10bJjhXALtyEkgnPBxcJnqzVa35b5DNHqeZr?=
 =?iso-8859-1?Q?LgbF1OVnEiqKhCyoclvheSLr0WgYdd9f/T4fFyXpUYHKf5Em2YB8LEsfNo?=
 =?iso-8859-1?Q?wvf4w6AWCCxUgQOu9qJm1srQoNUdJw1Ub1LWfsSdi57wVaxHEuXb/3WUmc?=
 =?iso-8859-1?Q?GHooiJ5DkrJv1QROVfQ4abmSq+4PAWdrzraMp9+VXwczwY1/26/CQr2+kN?=
 =?iso-8859-1?Q?yA4MR65c2nypkKp1I1UOfcy0kJC2vvzBfxoLN62ogMcEuaoZ6zvas80bNM?=
 =?iso-8859-1?Q?G8NN3QHV9hx4D1JDArJIwNCtso3ITN3AXyMXVn7cwelFe93rNL1Y8RHGkW?=
 =?iso-8859-1?Q?AzrEL8unioMNqLcCV+SgMGeunBmpH0A2cc157ryUG6WWk4H6yDM7SbEQ1z?=
 =?iso-8859-1?Q?EovPO2iv9OAMsvxFPCCyuuLms/4YUMzw1cEPZinugeqgcO3C9XIa4INbpk?=
 =?iso-8859-1?Q?6Ftq0GZjUIAzXoQPAdVjBrH7KKwzwdOTx09kIFX4hEksegP3GwwZOF4KbJ?=
 =?iso-8859-1?Q?TwbYln6MwtMkw4pl6SyTx/+lpwfPinFAn/2YMRnNJKr/QCyyDA/IryIk7S?=
 =?iso-8859-1?Q?bJjDClRjBhss00fAeuqrOtEQIIhnirSAam1UiFeCDPdTVUFt/piMsLbw2A?=
 =?iso-8859-1?Q?d5lwJrLPy/0YvcmOgmcFj4ughnsw3QqDlnUl9S6wXU1vlOpNvkgPlBGLt5?=
 =?iso-8859-1?Q?TQigpsiaUlhyYvHvaN3KvqrT2EA34YX/LmLtu7PWfGEYT0hD4m/r6FZAXS?=
 =?iso-8859-1?Q?3aSPnPlw7t110ZxdO5KqBfQ7+31ELF0sv1bE+DB7wHOLOtBQ03w1rx5iDs?=
 =?iso-8859-1?Q?PSe3LQ6/x9sv5xzOTy4DRO33LddgYu/UgpQd7tS613cUUB7jTQPKYhxDml?=
 =?iso-8859-1?Q?Mvqybt5tAbs7zpAgrtsI7Gs7R5KPQAMLtnR8FWAuzQV11563d8A9oQ1Wsb?=
 =?iso-8859-1?Q?FF/4Xbzx9gJrGNZ7ZVEl30JqtjJ3M2QjuZaxvJcpxf0RlbxKp4Kn/43dC5?=
 =?iso-8859-1?Q?myjQbO1pMwEqqSOQtQBX/e93ZlKP2r9WxfaaR7kxjIS/3yGoPquBJc7jjB?=
 =?iso-8859-1?Q?Zk7DL7U8sAVI+LqB0zzpAqJRT1r1jaAc8IhmO/QxlIuUwR2W3Z+Pyabbcl?=
 =?iso-8859-1?Q?tK6e8xZFcYnxZgSnx0XWYFhygz6VZaUmjnVyB78F/vmh8Bh8FE8EfUXAMx?=
 =?iso-8859-1?Q?8X3UtqztzjOAsh8Wh/oTIMsk6DbllfVElcBESwIc5aRIhhh66eJircZHef?=
 =?iso-8859-1?Q?itc7y7bFdIZ+8xxDjhx7AcXq26s/E5KX++rpVigFR97LNa8Yc9wmWljzl4?=
 =?iso-8859-1?Q?zA?=
x-ms-exchange-antispam-messagedata-1: o4BLMaGR/Fm3zvGj4dH3GAS6VS9t70o7qIk=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 9544cd4b-1aee-4d7d-70d9-08df507cd22b
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 14:01:54.1833
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ba695f87-644d-4185-a9a0-94d2dfd2f6c9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: sogPQYQaEbHn4MkbNiBWeeBvDtMMsky2wtmQkaa8rypv1F8mx8K1KXL2/I1uH3XX2C7nqgUfb5K5cWFhB8phB94v/H1rBeVJtxYv2oRPQKE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR06MB251283

> Actually originally suggested by Alexandre Messier in=0A=
> https://github.com/msm8974-mainline/linux/pull/12#discussion_r1527896241=
=0A=
=0A=
Hello Luca,=0A=
Thanks, I missed that. Adding Alexandre in Cc.=0A=
=0A=
Suggested-by: Alexandre Messier <alex@me.ssier.org>=
