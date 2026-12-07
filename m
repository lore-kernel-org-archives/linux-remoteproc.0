Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796634731;
	b=Y9CDXg4km3zWSxjx11vC9wsUtHRY7qVHGzp1lBFtXbem0uKB6gYO2YF4nhPc9ypIsBGW
	 +RsSRmaaR55YPEUbGnJdP/oApgp86gZxe5u5p/FkAe4hXNy/RJY7JDR91u3gQFQ75tvWt
	 fQDVIu04NdGJoeLBqynR3KkU6cLtwMYo0KGfuzIw3YQL8f52YlceqBtA5+VyCe/qdyRg7
	 +1FlzakOwnMr817mnT60EjBdbfTY8KkZqlTo7MLYf549DTOHykd/bGdH0zCyvccDYZdQz
	 64H71xy2jn+Qxo39mEO2DZpPooKDn/AClGDxgTQwzLVSCz+MkoZe7/wZQAchicX0dDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634731;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EOlrMt92IHi/PjRled5SUUsux6cQcIKXOEmDJrtvYDQ=;
	b=lbKGOYLiXB3wh9qqpaTcxY8lexUZIp+Lie/vaHDGC4moKHYRD9ATUgKh4z/iLsgCsIls
	 xvmmk4ZKx+BRsU7AeMuQ6oVF8CXJErEVc5buDG7nUz1ua5UxIcNxRnn45J2lBd9+oqXVe
	 tJJoQwazW4eW1ZFf0/zw8ojuVHeRuma9ks2j6Q5IhXuZkwRiWBZ0n9dTzB23klqTY0Xa0
	 z90N78hj8fFq/s/8CoPlqch2q6AXX8uJBqylNDhG0Xx9ITWDmc4pJmYLSA4AXxVqRR08o
	 ltHpz4zrOc/mx8mzphFJ9vdhiOhFACl0Ko6k63tndxuDzlsgwSgYYo81QhYfSmsw09w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=UsoCws5n;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=MONBn0tj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C311606A31D;
	Mon,  7 Dec 2026 09:12:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C311606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=UsoCws5n;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=MONBn0tj
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B76jO6k3492335;
	Mon, 7 Dec 2026 03:11:56 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=EOlrMt92IHi/P
	jRled5SUUsux6cQcIKXOEmDJrtvYDQ=; b=UsoCws5nW+JuGXvzWORZ4PpvN4tQq
	tAca6tmHK0bWAomeoccsQgKfr+o2cKjydQlLcnjIclFa567nEnjMyTV/hessDm1O
	EvKvAx2s3p3mRMCVL0/yTaJvMBQHdwdkc+7P70N/ysXh2BGGfHuKfebzTM/GiAAF
	QmqJjzas//1dVyVaMAxiWRMBAzcj8IewCZbpMFsQkrwjt1hKvxpMQ/3qqHDLDn75
	Q+147E38Q5gbXOHfTEjZDk9g4zU/mzMDP2H/9JHSbO+Mf8VzJHPJUSlXSXYuqLyB
	bJq1T+8W/DQYaP2VWCLPPF+oTDa5f8cf3x9mH518USjatJRBI2pFUWUCg==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013070.outbound.protection.outlook.com [40.107.201.70])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jdqcbgt4n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 03:11:56 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YPgV9zZzLRAM069wHDim+Fnweo2JYGlQ8FlMAO/E5cmpuGWnIV6rRpT4BrIGCEh8U+hrKbcu5Z9/FOnSUYlpnvnSq8NmYQp9eCQ9i035LC2BpCzio5snIbFqylgmfiAsakKaSfuCfE4G/oDBPDLzGo7tD+4EYsV2ZhLk/kZcFGx75ZAgdcuHr1d8U9NUkYfJ5riab3BOJd6DrWbCVPMY0RhTV5UsvErtexJHaXUYJNVrxB7+THpVL0BQVwJ8+22ZYt9UmVXq4aqhHzNiPqqABXv1gvF5QFRuse0OGvEaYSqyjahy7sHRZrQhvHoYRRRuU7U9s+7byml+zK7OVcnjJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EOlrMt92IHi/PjRled5SUUsux6cQcIKXOEmDJrtvYDQ=;
 b=SCXootNFXBrPvb4jK5VWQfudav1ApzLwHGPI+BSSlw/RGSwR3T7bZq3EFAcGfgNERWiZBORNpSlV7QLgG+fC6bvE2bPZPH3rGcvqHxDAFnn77d/bte2zuOrqW0ppcXnR0SG/ZMwkJx0gnGfqLm0bEWAxURIMlup0U554zCnPrmTGVqXL2VK9OGIFcLLTmlSJH/uPPD4qcImhombNPXlRQm+7oLqaSVRllRihqayWeTJLLdJ1llXQvPz7GlLJYvSIMTG8TEoCuo2HqVEjVNHXYZKlkCc6pgS61vNet4g+UkPHAb/DdwkNdr1X2qJNYufcygoLbmpa0wZn28qA927EbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.195) smtp.rcpttodomain=kernel.org smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EOlrMt92IHi/PjRled5SUUsux6cQcIKXOEmDJrtvYDQ=;
 b=MONBn0tjbTaxVSHVGcqGidRrgiBK9+cTIBV+TgQdo/WcDxLbmXIl18NTPT8uncwqS0SrYrvp7BGvKS9vKcBY7GhxKs4aT4dRl9sEhqs6pt4U1AMkMhc5Ay76y/ugh8jIeThE2Z3zS2Bei0LMCVHuNlIwscuVoNjI4lq8/hF/2no=
Received: from PH0PR13CA0010.namprd13.prod.outlook.com (2603:10b6:510:343::35)
 by CY8PR10MB6873.namprd10.prod.outlook.com (2603:10b6:930:84::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 09:11:52 +0000
Received: from BY1PEPF0001AE1C.namprd04.prod.outlook.com
 (2603:10b6:510:343:cafe::a3) by PH0PR13CA0010.outlook.office365.com
 (2603:10b6:510:343::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Mon, 7
 Dec 2026 09:11:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BY1PEPF0001AE1C.mail.protection.outlook.com (10.167.242.105) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 09:11:51 +0000
Received: from DLEE207.ent.ti.com (157.170.170.95) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 03:11:36 -0600
Received: from DLEE205.ent.ti.com (157.170.170.85) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 03:11:36 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE205.ent.ti.com
 (157.170.170.85) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 7 Dec 2026 03:11:36 -0600
Received: from localhost (uda0868345.dhcp.ti.com [128.247.81.148])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B79BakH1863572;
	Mon, 7 Dec 2026 03:11:36 -0600
From: Hari Nagalla <hnagalla@ti.com>
To: <devicetree@vger.kernel.org>, <linux-remoteproc@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
CC: <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
        <mathieu.poirier@linaro.org>, <andersson@kernel.org>,
        Hari Nagalla
	<hnagalla@ti.com>
Subject: [PATCH] dt-bindings: remoteproc: ti,k3-r5f-rproc: Clarify AM64x Single-CPU mode requirements
Date: Mon, 7 Dec 2026 03:11:33 -0600
Message-ID: <20261207091133.2114692-1-hnagalla@ti.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE1C:EE_|CY8PR10MB6873:EE_
X-MS-Office365-Filtering-Correlation-Id: bfb472ff-5435-4103-e7cb-08df544221c3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|18002099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261022115727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	cw2koHOseEZwpCOSzfUi4M3WfZjHTzL6QPAQFGLrZdDpf8xpCFDIxRuDL5MJtP1VOnn7zUchkgT0y0XNgdjhgbMFqmx8fQudgPAdblMuPUl2yk5sc2UrSajtqpYCwCA4Cr/zPALpzeAQsGiBoXYUQ6YnsVE/za+vYjElsAAjl4KsgdS5MyjiPmWaOe5FBTeNwE0AytiUs4LT7ff6/32lOVxtc4n5S+M/6LXDCB2edlYngazcgf5H/tBinVVnWxk2iw6L6Fjn+i3wJqetVCOEE6wUObFTQi9OKJ0MIdR7u4/J9HrV12gFyRSFXIoY5WFVf/TbXXehYg7rYYBXJuDyjlyL3zcmUFUJ6G3z/ATLzavUFY4UIJtJOShRo1bTtWZC8SAK6AJBgcLkviD/YJAHXRGJwjh46LDmIkGITQ3SN8b9NPhjrcw9hZ/6WsPmBlBeO0PQEeRiwjVlYofLNqVmdDMLBOHONv2MNSfBz06Sukp/ncfQJJwXGfmrV9t0wUbsxwuMCYGcy5w+Ro777eX3pbbZAf97iXMaZkck+LQdyCFzEqKWjbZcO9Wl360ynWLaR5kSJNEuJEbx9dUl0bkiITniXhotRTlU0D+KkUOrxL9Ki4Qn5QCyx+BHLokeDt+O7TXJqf3FIKUugB2eiqEmVT6jt4TDOyBfxIS8DLbOHwFu/EzBdUOGkQB/wtt7f+RIE8NCBi5S34PmLEgUB3c4aw==
X-Forefront-Antispam-Report:
	CIP:198.47.23.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet201.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(18002099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261022115727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	YHwTSddRbe5TXrXXO8DpPUBQC9+Ut4c6POwSqYZSPaJ199bDU80bZe/TP4KU0NurhyANzxB9dX2XJLTTYXNO3Z9jG+BFNEPol0yU+vo8zFciDOckXuk84aaC2Mjrskb66jkQ3Kl1+6xcL1SiPuCRWkxDKQ1nE5DIZkIbpm0sbzJdLBssBT2Bb2K7Hs8buguNDEJTSvCWzj3gM6BfU2Rr/8b0+OKSUFfzLmNXOx2U+GobF71LNQ2r19JG+E5tAzRiNdeYE5NNtumCdbggfEncq07HqX+BRGBTc033xyS3ZdFptzvqzCO5KQQfo71o7CzEBvkmm44EibDZZSxvwPEhGis5HP4z14k5cX6YUgHU7fLKYrYl4aEZjvLt9fCY2eY9VWQE6kMZdRrsZPK7y3KlstdEEMuf94nDN3mME2HqG311Pcb59cSDRqp474su1WIM
X-Exchange-RoutingPolicyChecked:
	lKIgUIZ+vQaCirsDsnFreeJ1qrLnMVDWtxHKQMH+mLywE9DAImizcuYYdxLlYWxHE5Bfnt9I3cujBTOLOWkIsbp5wpdVU65vbIMIFCdNjcLRy4mPaih60/I89JiCXtCDBLg6wS8oM3txKeqZ59ZE/fBWwG2oxNC7sFo2BxZ7gVjlmurp4HIcDQitk8KS80nGCd0cLl/cRDXiSvMAO3tJyf6rJyhB4OVueSyjs6aH1EaLHUjxN2C1G9f1TDowcOSggDRGViGhPOkYbBNktgEo/TtFm0PhPM3dzk+69DvYDZk7/3NLbPsSwlrGHqCddcxEoZx8d/4CkZsu4IJSW9iAUw==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:11:51.9638
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bfb472ff-5435-4103-e7cb-08df544221c3
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.195];Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0001AE1C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR10MB6873
X-Authority-Analysis: v=2.4 cv=bbL+w+PB c=1 sm=1 tr=0 ts=6b16785c cx=c_pps
 a=TIrfisv4RLRSz7TGcqIxpA==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=sozttTNsAAAA:8 a=pOsmO3OD-L9HlHTwlg0A:9
X-Proofpoint-ORIG-GUID: SFgajIJr0EEmsAhBaKb26Ah6H0KAp480
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX1Efn9FD8EwKB
 MpjBgTdWAR6GvagJnOE8MJB0LRtaz8W+VcOX7h7MyljRrPBNZJBzgH7ekEJe0gW4t1BcTslqDe9
 qfHaOQZN/q5WaiFE2uOvPfArsntywi0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX3b37ZgelV00a
 a1l9iggM1HFkVwt2xk6LEVKA2UQbqKtdYMij5sDcUligNaTQExa7oOu33Cvwxyxfd39HCtXRm8m
 v0yl50WczQdV49iKWa6XS1RY1rBfCkW2EOWxS3wuMbwfDV8gEZP9JTbERoBehxmsE/BbKEnHM26
 Vm7a5asnIoUd1u2ReMfxn14BdhqAXpaIMQej2Z4RAQJG5TVcp3tSsIM3XxHqe6DQCkZ8RRS7elc
 UtVsDIpkCxeT0Y4Awm/ZLLgf1a4Hv5qAeBfRaYTfr7PLN06hcKkClz4qNUcBBY+jMqjTkSBpMwP
 Z98SkbhDlNtexRC79jA51wExyD1UQx8GtNAt9xUCkU7itI1+VrlJIIEKzkVgmb9Aw98d/m+H9bO
 BP7mRFTg+fqYelczmJKyTJgy2jk9CnOwLwZvVPx8MDYQiSSuvdz5IzyXGr/aFA95K1t+cboDA5G
 Uw1b6P2Xi7q5fd+NddQ==
X-Proofpoint-GUID: SFgajIJr0EEmsAhBaKb26Ah6H0KAp480
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 suspectscore=0 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070026

Improve documentation clarity for the mboxes and memory-region properties
by explicitly mentioning AM64x Single-CPU mode in R5F Core0 configuration.

The updated comment specifies that these properties are mandatory for R5F
Core0 in LockStep, Split, and Single-CPU modes, while for R5F Core1 they
are only mandatory in Split mode and unused in LockStep and single-CPU modes.

Signed-off-by: Hari Nagalla <hnagalla@ti.com>
---
 .../devicetree/bindings/remoteproc/ti,k3-r5f-rproc.yaml    | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-r5f-rproc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-r5f-rproc.yaml
index 14e6b2f817b3..49012e50ab2c 100644
--- a/Documentation/devicetree/bindings/remoteproc/ti,k3-r5f-rproc.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-r5f-rproc.yaml
@@ -140,9 +140,10 @@ patternProperties:
           Should contain the name of the default firmware image
           file located on the firmware search path
 
-# The following properties are mandatory for R5F Core0 in both LockStep and Split
-# modes, and are mandatory for R5F Core1 _only_ in Split mode. They are unused for
-# R5F Core1 in LockStep mode:
+# The mboxes and memory-region properties are mandatory for R5F Core0 in LockStep,
+# Split, and Single-CPU modes. The mboxes and memory-region properties are mandatory
+# for R5F Core1 _only_ in Split mode. They are unused for R5F Core1 in LockStep and
+# single-CPU mode.
 
       mboxes:
         description: |
-- 
2.34.1

