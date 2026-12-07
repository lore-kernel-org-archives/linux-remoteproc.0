Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796658646;
	b=zgNw0T1Z5/qPN5FUY6RO0emMvcsTxy7S4dFOiVcCaFXmzAIlYMdJCBKDqY2jCtuR2nXz
	 I9FWFL04N5YU1QqNLpbc7c/VxN8jt9oUuOh0owR/MyMa1z6CkO2Gd7xsrrLkLOUohAnXd
	 5GVEgW2kbIBnUG5mjdpMNXcV4C3v7PAKnLM2V9aCuDNnFzGhhSn9ozv+9MiUF5oeS6dHl
	 62RWmVM4HlVT7/1ugwnTbhm+K4rHrZdhALQfjoWLaHjCvJv5cqA2t3px1V/WV+Nye7TAt
	 KG/aZWovBSDhMHnchp5Uz/3P4qvwTh7FJjJoa1CqI4McBQruFJLsGZNuaiv2mAkI9OQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658646;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:CC:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FoQFuy93mFiXeuQk6qxveyrugZGXLzQTbV16TxioC10=;
	b=JHGDlcf3cLk3YEUfZ2uY2w4uTlQqAOpI1FxqeghtYLB0dh5MPV4T7jdTbZRyLOIgH7UL
	 iroTrLgdm1a4Ek+zdkNU0zSY0Qte+4QFMoQ5uzFOUmui4WUxLlOGNRkkDU/Wr7zBB/rs4
	 MFn7zbbNu3cO9IYVLG9d6nSrWGIFVmtgvy2p2zBHk6o4ac4NFwd6fxGySjumTmTX3N4um
	 v6BPGcLIrXhalXK4jDksvKVrbFxa4OOx2RAamYY31wTaa2csR65Sd0BfO70CVIEgt8CiQ
	 dUYpqJ1nl1ABcl5Gy9u90Bw2vjWa0yq3rBFHC4es2OCLo7YuJ9VLkKd+BY7E3vDgslQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=ORVdtgsU;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b="E1/rh7OE";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB8E606A31D;
	Mon,  7 Dec 2026 15:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CB8E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=ORVdtgsU;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=E1/rh7OE
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7Ff8jb708915;
	Mon, 7 Dec 2026 09:50:26 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=FoQFuy93mFiXeuQk6qxveyrugZGXLzQTbV16TxioC
	10=; b=ORVdtgsUkuZx/itYUCmCttsVYlcxPvYVGS+x2UFv9cgVfQxnkJD8sspaH
	EHiVb5H2eZJImU9P1tmiZ6lNNhBmv5UIgcvROSjWxb7XH/7kdT1cK+MmfHgAO0bE
	EucIMZyWjfcgU9tp7vnjHjPOMRC9ZzPQpJDehiO3bkvBc0FbDj33JWA5jsz0gpPx
	WLp1VLfWd4EYQT/DCHxDXIalzQFwFlrSKxL6aq05kcws5i5TRUGkkaslQJBx7r1/
	INvyorf/wzvm9kVKBSDgtXXBPjfdkcxoyGu+zBUWOmKFaYdU10KTL8uErY2zN5LV
	e8M7srPfIvfXrviCnBrQn40pBe0Xw==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012015.outbound.protection.outlook.com [40.107.200.15])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jd2v9edqc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 09:50:26 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KODNcX2ESITQFnwtbcCmMXSzj2z5ZHBanBL5AhyuJOsCm6KGExjgM4o1DttsrPs4SWUcN8W7zzMSJFjIansS9CtugnWx4wG064J9VXF4iMnaJfiClABO8e9N6QyxEHHbxkM49lAF6tTsofDOmVE2Sd9y/MCPSkS3vrvjg4PVslvltQAYhbZnGfNR1iRES6zIyxD85GL/uU1Y+pFW5NKCXaX9vz7Lp2nF1zYIMn3LSKPN31NN7RuSV424uiqQzvdlJo+2pFG42f18kpF/kd2EWgpto3kazT9J/moH62ysheTfTRX3j6OPFOhYFSLCbMBSRDmZVg84Zq8hP5baPm9nSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FoQFuy93mFiXeuQk6qxveyrugZGXLzQTbV16TxioC10=;
 b=fSY1sLrCV8SdLXuyZYtWbmy4iq+NjOeO1wxAfrPe8Up/DDlJ+33vUTF70cwMSxTovGWtfN2E1dNIdmO80wfXbf2EdKSmcNevCwDlOxvjSih1cAsxgibRupm7lKjntxMMkV86e33WZ4T/PPq/gV2rZnQ/TMiMwNb5+ZctveVxxPrD+k1R5ERlaegPrJ7OoDJq36TUQ/HFqBo/hRGjUMEkLzsl+N3spzcHlwG/WiGqBKZ8l/E2iWDBSUWRnAsHBEgK1VTT/Ptabg7CkkHsZ2bQPcKrZXA5GJO+Cf+B4daa3WZgR8J06tbtVzHTMa2hy5w+XlZIkEtII/ibexTQ1GWlGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=valla.it smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FoQFuy93mFiXeuQk6qxveyrugZGXLzQTbV16TxioC10=;
 b=E1/rh7OEMl4JY+zMjD/jKBaX0TBnjrKJnfuVLO9PaRp9xKSFJVlaYR7tZZcjcZ9ddsF9b+DdE3z/6UfwkP8EspoImCYPYR8pJ122oOompUHXz2z6PYBOdA28CvBpHgSZ4BTzaU1bzM/sdq/tnb8Rd2l9ObpydGgr2sdIo9i2jgM=
Received: from SJ0PR07CA0022.namprd07.prod.outlook.com (2603:10b6:a03:414::24)
 by SA3PR10MB7043.namprd10.prod.outlook.com (2603:10b6:806:313::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:50:24 +0000
Received: from MWH0EPF000C6193.namprd02.prod.outlook.com
 (2603:10b6:a03:414:cafe::18) by SJ0PR07CA0022.outlook.office365.com
 (2603:10b6:a03:414::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 15:50:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 MWH0EPF000C6193.mail.protection.outlook.com (10.167.249.107) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 15:50:22 +0000
Received: from DFLE204.ent.ti.com (10.64.6.62) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 09:49:43 -0600
Received: from DFLE209.ent.ti.com (10.64.6.67) by DFLE204.ent.ti.com
 (10.64.6.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 09:49:43 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE209.ent.ti.com
 (10.64.6.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 7 Dec 2026 09:49:43 -0600
Received: from [10.249.33.173] ([10.249.33.173])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B7Fnh892486825;
	Mon, 7 Dec 2026 09:49:43 -0600
Message-ID: <f7978974-fb4a-4833-8b73-9bc8bd5a5f8f@ti.com>
Date: Mon, 7 Dec 2026 09:49:42 -0600
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/2] remoteproc: k3: Report a remote crash to the
 remoteproc core
To: Chrispine Tinega <dev@chrispinetinega.com>,
        Bjorn Andersson
	<andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
CC: <linux-remoteproc@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        Francesco Valla <francesco@valla.it>
References: <20261122221755.88160-1-dev@chrispinetinega.com>
 <20261122221755.88160-2-dev@chrispinetinega.com>
Content-Language: en-US
From: Andrew Davis <afd@ti.com>
In-Reply-To: <20261122221755.88160-2-dev@chrispinetinega.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000C6193:EE_|SA3PR10MB7043:EE_
X-MS-Office365-Filtering-Correlation-Id: 3d679a05-de82-417a-aeb4-08df5479cdd3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|82310400026|36860700016|23010399003|4143699003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261022105027099003|261026121527099003|261021121427099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	MDA8xtDe6VLjhJMqlLv0omYcD9e9tz5iWX7J3JrEZfEMsfvyTffnGfM4clvMOyvB4a2YQMBNkZD9GdOIeKyhopVm6t8rZthSHrrSm9uHwBcerOHZhqMuFauDs339AmmjnIC01tZMjzazPBG3PF9ea50zU1MVZRwXjfBW7u6dhHUevkgBG6kYoWe1nit0UZM/Hd8MNCUGRrT5HgqC1sZkUIb0QwSAiHFZpNVV7CPTCv4BgZVg8dBMMtoij4Q5Og554s47+f5qXqj4ieS2KBhAE7qtfp061iJimzqD3TXiFWBDwEHh3MRA/d48YyOtNVefpCudtbfh0s5t2+Dlmf7FbOwkmpiWG9G2xUCIsLcUT9g5KWu+LW3cQKmbhlnWv1UUmDgqe29sW9T4v3PlEvRPoxAkCvAuSsBNJuvLEt74U3we0pfQXYg0PbNVqjhRcywDKHE797Q5KFT5X0Bdy5w88F5PxzuQB+xN+sj/qYq6dWOwCtTh+9ToqiqfjG9S42Ea2BjkbGh6cSlu8qyXYvbZLkUSJzdid9YqpTYc98rG/Zz6BZBmwlTt/acZX0Tf4Wc0PvO5MMKzl25VwnfmvkQiU4ZwV2bNe452Gg7YVtztwq0/PR1QvyrRTx0Lxviz1z+6J9t5jHTNRcf23sYpSMYfkbkmcbsFwrZtnnVIIuejryexIf1b5TApZ5adTxwRkEmzV9OxiKHbq2ZE1RnGWyC3uw==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(1800799024)(82310400026)(36860700016)(23010399003)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261022105027099003)(261026121527099003)(261021121427099003)(261021123027099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3WKbPM8N3WMWgBObnoyuqaTxiKDJwj6FBSaNqzXk4aDkbk7jf5qDhHnHG2AgousTQWQ636w5Xy5udMYLykpgwzQz2QvFjJzbVp7pklLBKCPt9bhzH99L6o1KBktAfOKWSHV+mPkzm+mCNvctqNIk5/3qPs4hM9z84kDGRJP9p0ymPlH6VkOqUCQnopGLFO72jnTlct3lDTf0qzfDGMaMXPBL5EvD0qmhPcCB88tHz4mkI5hrxVuA4j/Z7deKrQz0EgerjIvrccU+lXiepQPpl6PQaMAXDmfK4H9QWBEcHCcZqBjAbjxchcgBBI9BJpP90TMwIlhG8dvoHUsKvDvp7CywMF7ufbaG1nYu8b4EIjMtc9j3ngCmxqQbyFG8h6YAl7pgPxd5RHR07UVBKeLLIwAdjmCz05Ac6ekAo81wb6ylHKWbSS3/AlqdNAzkJvXI
X-Exchange-RoutingPolicyChecked:
	IS0GrWC1id67SFJ6Rm/tQCKQAi5LriUeVWFHFnAjP90rkelqFKO8c6Ti4nQy1bg4MkJgqH3rJY6H7jaonxe6ZQRsryHTXp4Frd9si4SmnvtJEli7PQ7KWu28pbtxoh99s1t/OTgqnPtX9sgvnA2Y+EjGPgzBPn9UJy8epyMeWZPeWviVdS3T9usX6hcivtofaIEo4Ntsk2A95JfkZEyygtKobtkA0Syxo+Jk3P4w4p+dXbP+vVAef0zcrxFa5rrNsbW44LkYB9eOkruqD0IhjhdZ+ERAyjEH12aQi62JliOG5kZqYvseCgTkj1Py5cem1O5SlMBu0wnaKEvjm2zLpA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:50:22.9828
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d679a05-de82-417a-aeb4-08df5479cdd3
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000C6193.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR10MB7043
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MyBTYWx0ZWRfX8olg8w6RpIzW
 7I3KrULK/+Zs3kbDdHfMbTbVBWs7O9BYckcVruux79W7kQ4NzewCxTOnW+aBuAhW/pV0Aq+0owH
 4nhM/g2OM27YQ0tSl7bDMkJrfypnkkI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MyBTYWx0ZWRfX4xr5A/SahuAp
 dwnnRMZ2AbQRrPPl8XaXZS4d1gw0f4HJU4lsoGaJAt4MJb+/0goFgzz/8yx76z79efMlCWd+9bm
 00sT6HE/YUdKMcKql6OefTnhx2I1d3rdt/zAPt71dk4AHk/nIXYrln2UYd4F/ibiefoit4DxsBR
 p+QGOkWCff5hydnUlQu2xxXCaXGchdpVjTXbQoV+sWCAZGnTJjtIYgdjfo08kxOtNm1zaR2ljgz
 SClV/dV1zlT5Q9Bk/ncKw1IOHCGtaQ5nU0BHuNNR1pydXFgavn92ecHdPIS0qbP0TrYTFCUOMwy
 ueI1WiSRndN3YUnIXez9JaV201IIuGVT0b9RS2oyIXcw8GK6NkGB1L14MXrrBTGKiNDXEuvpFgs
 2VxEeJWS5fWZA1YdTeG3DaLR3yaGztwQNPMO3Bt+blG8M00u9Jm2di8l3xEyGJE2HgPMRGmqcDc
 Qkbjn5WFOK0bHdW6SJw==
X-Authority-Analysis: v=2.4 cv=dsxOmFg4 c=1 sm=1 tr=0 ts=6b16d5c2 cx=c_pps
 a=CD2IJdD5qp8L8UJuiUkm2w==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=W3nyKcdgAAAA:8 a=sozttTNsAAAA:8
 a=oiAYR7Jfoywl7QR2eVoA:9 a=QEXdDO2ut3YA:10 a=a2NxYGiWEDmhr8eO8MAa:22
X-Proofpoint-ORIG-GUID: d7u5yg3f_QydCiNafFfTzTBQGPfzJLrG
X-Proofpoint-GUID: d7u5yg3f_QydCiNafFfTzTBQGPfzJLrG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 bulkscore=0 clxscore=1011
 malwarescore=0 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070053

On 11/22/26 4:17 PM, Chrispine Tinega wrote:
> A K3 remote core that faults can send RP_MBOX_CRASH over the mailbox,
> but k3_rproc_mbox_callback() only logs it. The remoteproc core never
> learns of the crash, so its recovery never runs, the crash is not
> counted, and the core stays halted with every rpmsg channel to it dead.
> 
> Call rproc_report_crash(), which may be called from atomic context, when
> the core is RPROC_RUNNING, that is when Linux booted it. The core then
> moves to RPROC_CRASHED and the crash is counted. Where the driver leaves
> recovery enabled, recovery stops the core and boots it again. Where
> recovery is disabled, the core can still be stopped and started again
> through sysfs.
> 
> In any other state, keep only logging the crash:
> 
> - An IPC-only core, RPROC_DETACHED or RPROC_ATTACHED, was not booted
>    by Linux. Once marked crashed, rproc_detach() refuses it, and the
>    drivers' remove paths skip the detach and leak its resources. The R5F
>    has no start or stop ops in this mode at all.
> - Each K3 driver requests its mailbox before devm_rproc_add(). A crash
>    queued then would not be cancelled if probe failed, and the work
>    would run on a freed rproc. The state is never RPROC_RUNNING there.
> 
> Recovery on its own cannot yet restart an R5F: the reset the R5F needs
> before it starts again is applied in its unprepare() op, which sysfs
> stop calls and recovery does not. The R5F driver keeps recovery
> disabled, so this does not change what happens there.
> 
> Signed-off-by: Chrispine Tinega <dev@chrispinetinega.com>
> ---

Acked-by: Andrew Davis <afd@ti.com>

> Changes in v3:
> - Guard rproc_report_crash() with rproc->state == RPROC_RUNNING and keep
>    the dev_err() print in other states, so IPC-only cores do not lose
>    detach and a crash queued before devm_rproc_add() cannot run after a
>    failed probe. (Sashiko review, pointed out by Francesco)
> 
> Changes in v2:
> - Drop the dev_err(). rproc_report_crash() already logs the crash
>    and names the core. (Francesco)
> - Say in the commit message that recovery cannot yet restart an R5F.
>    (Francesco)
> 
>   drivers/remoteproc/ti_k3_common.c | 12 +++++++++---
>   1 file changed, 9 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/remoteproc/ti_k3_common.c b/drivers/remoteproc/ti_k3_common.c
> index 4b6da3363..29ca51861 100644
> --- a/drivers/remoteproc/ti_k3_common.c
> +++ b/drivers/remoteproc/ti_k3_common.c
> @@ -61,10 +61,16 @@ void k3_rproc_mbox_callback(struct mbox_client *client, void *data)
>   	switch (msg) {
>   	case RP_MBOX_CRASH:
>   		/*
> -		 * remoteproc detected an exception, but error recovery is not
> -		 * supported. So, just log this for now
> +		 * Report only a crash of a core that Linux booted. Once the
> +		 * remoteproc core marks an IPC-only core crashed, it can no
> +		 * longer detach from it. The state is never RPROC_RUNNING
> +		 * before devm_rproc_add(), so a failed probe cannot leave
> +		 * crash work queued.
>   		 */
> -		dev_err(dev, "K3 rproc %s crashed\n", rproc->name);
> +		if (rproc->state == RPROC_RUNNING)
> +			rproc_report_crash(rproc, RPROC_FATAL_ERROR);
> +		else
> +			dev_err(dev, "K3 rproc %s crashed\n", rproc->name);
>   		break;
>   	case RP_MBOX_ECHO_REPLY:
>   		dev_info(dev, "received echo reply from %s\n", rproc->name);

