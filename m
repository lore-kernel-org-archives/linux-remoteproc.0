Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796658752;
	b=Tisxbxw6v0WArEbVDo9cPDzbP1PSsj9HVAiarKrsdI3gLeXrfE+i5jplI3ykILbyh4FW
	 4BapGywHou9er07jeu2JZqjZIK+BjcPpDWbj1BpDfAYiXes3xdoXCEni82Q5dTSZIlVEa
	 r+J6W8JrCL2PUkVapzgYMvsyWMYtnU6dwS7hSe9p9VTu/SWdhK/2H3wqjdkGzGQT3XL8O
	 UcCR1HiajSDrzwtFVRz6s1hG4qwZqh7B2ajZ0yJ0hDjXjLDyfXwd9LRvZky1qBLC2ms+w
	 asNK5IRjaYmv2w90pij/BqzsAQWu0CaNxlsrLVyLad5avItIfRvPClCggY0S8lX2c/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658752;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Fw4IwldK7nLHFaf4B/Dqq3WwlgHWKLUs9L44eOKFPgY=;
	b=gi0YMrQNVM2IvRSh9AG5Qy6U4Al4f0Q7j3KeRyNEGoO2m3qOWp9qoJurKknhQVif2+CA
	 te8XLtzKfKvJmlrSTQL2hDZxnRC2FLOdr697KM2nbuBxwLcm8hsksA7dlF9xlRtglhoaa
	 TUXmWYklZTQaAf9VY1pXe9vjNWOZLDG/lpocWPliBe3YUWSbCEd1H0MpZ/jy/d0u7iWmI
	 j4KIleSOJavtoJQN2f/BxbeBwWF16JcT662egyJJmwzlzbehOOhW7XExBmcMWS1s0qTqB
	 L3WVN0aIJSjkKVIa1BNLvkXVX2qj+OhJ2dxzKdJq8IIWpOp0BaS6o7eAAyLv7D0t5vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=UaPdcZLN;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=qkHP2UlB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11630606A31D;
	Mon,  7 Dec 2026 15:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11630606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=UaPdcZLN;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=qkHP2UlB
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
	by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B7FfBB6350773;
	Mon, 7 Dec 2026 09:52:19 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=Fw4IwldK7nLHFaf4B/Dqq3WwlgHWKLUs9L44eOKFP
	gY=; b=UaPdcZLNP8dCq7/lxid2M+O62jzB+yt26eHQJ+d/H9ArZY04raAaECHEP
	K/5Y7Qq4CCnP730LtPp1maqs8hXNSaaLeo1LU4yzkPnVk814D5SkAsyqICsr15bK
	EgmJFvu9snSAhsHXyAJVlGUH+hj1v+Zsd3UngGeE2jf8jx9nl1ZDB4aLu0pEWEWP
	FeDQmW4CLQjNTDbSYI6bTBSCX9ziqXlBSc/gF07klsh9BeB2XJdebAjjqcGNL8/Z
	2iZwQPFlnV9xOJj6VapmnqxX2rj9WCHGTaZvkOld6QlmK4GFeougo0octI8rzNrW
	wMEr6XvMRwFNxhyUgXzHQEkeFKSJQ==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010010.outbound.protection.outlook.com [52.101.61.10])
	by m0380145.ppops.net (PPS) with ESMTPS id 4jdqcbjpjk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 09:52:19 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aGSc77lR/egvFh0H6iPZa2VYg9XOtjC5YRNLTQCGSRH9W/CeKrg1oxctoSc4VjTDzxBLvszypah4XTia8bjIk0DLXhlk09rjMy+cwOzJj8wp3VEryJ2Cs7pHytHIOSdCTFXgd5pbftSbD05tSAuSX8Du1MKqtO1acfygCy3/rHDodkHgUOxJzAMwf6eJgY/WzJwPnpYNOm1WUByMo/BKEF2JrwAI2Zse73eiHIvyI37bl36tRm3AWSbs0d8+7e0iM9PNds7m9qSHuxBvDN4nL5ItE7uI+QcLOXcywE96eLXaGHEXAi9vonjVMl1vv/pavOjFH4nufMUsL5I+J8LsAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Fw4IwldK7nLHFaf4B/Dqq3WwlgHWKLUs9L44eOKFPgY=;
 b=EYdmCIUYTYZUBhLkk4qASGrpL5j9KSONvOYO5r3W0Fjpq+7VSXNi97XTGjNbdH1VnGurF6BTKyA1gdX58sCyZw8b0wF72qIC0zSRWztABx0zfeIm8InUcMiHQEBxhe3WEzqM9CTLRyGrBgOyHCiA/zAWf848E7G0jWDFxqYBColmA0Z5QUgXSXDSYfbaX/0uIhhg3fpdr/EGJmQnVagZ3StBbFLUkwlWS/IFnocUEPg7xkl8KvOt1rDdeRfMVmjCenMhW13Wzt0zlTE9ssfP8gKkNXFXGosw9SdWw4W2jp2uMBHokWGYACiM9ICTAv/tp4Wy5RCFwOswHWgJwMLb6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=valla.it smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Fw4IwldK7nLHFaf4B/Dqq3WwlgHWKLUs9L44eOKFPgY=;
 b=qkHP2UlBOy5hNR2nf7opFt9FKlDmXDirip4517clgu3Z+VqQ7Ap1u7jqtEVklKwAqzstfA7ULQbBRGokEg623h3yVxQJOOQQef0c+A/dl6C3mSb7e2Uh5adeqlhUQ8hTWm8AuPs283K1mAxg4ctWc18hho11D/1NOMK2JkS/JcU=
Received: from CH0PR04CA0098.namprd04.prod.outlook.com (2603:10b6:610:75::13)
 by IA6PR10MB256933.namprd10.prod.outlook.com (2603:10b6:208:5f8::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 15:52:16 +0000
Received: from CH01EPF000BE943.namprd02.prod.outlook.com
 (2603:10b6:610:75:cafe::80) by CH0PR04CA0098.outlook.office365.com
 (2603:10b6:610:75::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 15:52:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 CH01EPF000BE943.mail.protection.outlook.com (10.167.244.135) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 15:52:16 +0000
Received: from DLEE214.ent.ti.com (157.170.170.117) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 09:52:01 -0600
Received: from DLEE215.ent.ti.com (157.170.170.118) by DLEE214.ent.ti.com
 (157.170.170.117) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 09:52:00 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE215.ent.ti.com
 (157.170.170.118) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 7 Dec 2026 09:52:00 -0600
Received: from [10.249.33.173] ([10.249.33.173])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B7Fq0XF2490096;
	Mon, 7 Dec 2026 09:52:00 -0600
Message-ID: <0b9c754a-6345-4ca1-ba17-b9fbe12668f5@ti.com>
Date: Mon, 7 Dec 2026 09:52:00 -0600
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
Subject: Re: [PATCH v3 2/2] remoteproc: k3-m4: Enable crash recovery for a
 core Linux booted
To: Chrispine Tinega <dev@chrispinetinega.com>,
        Bjorn Andersson
	<andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
CC: <linux-remoteproc@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        Francesco Valla <francesco@valla.it>
References: <20261122221755.88160-1-dev@chrispinetinega.com>
 <20261122221755.88160-3-dev@chrispinetinega.com>
Content-Language: en-US
From: Andrew Davis <afd@ti.com>
In-Reply-To: <20261122221755.88160-3-dev@chrispinetinega.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE943:EE_|IA6PR10MB256933:EE_
X-MS-Office365-Filtering-Correlation-Id: e093bbed-8213-4ffe-f7d9-08df547a1180
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|4143699003|5023799004|261009223027099003|261021121427099003|261021123027099003|13003099007|18002099003|22082099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	YS0ID1obU4frscV+bYh+gt/cUPMQtrDEuUKYYouw15RiCQTTmN/TRVNjrkqbw2J1xOPKs8riGWYklJTY0XJ4JNSPqgl5ZzV1ltasW5nji9N6DcsCCNMSdP+/3jEgDfw4rnKzHDh40h9xAGYYCSFO/XPBW742FK+yvUBjE5yeLng7GURdGD8MPU8++vuac6bJv2m+uTjTDbevuSNxGEuCoBTmi6vIeMtZhhwhaj5h/JltBIBmA25KLJmAPefpKQ2AAoR2sAtY939Me4gsRPXbfXdDBooMmicoT3f3DdOpIVWJ6EwQmrhVMQx2c6zVr8hZFUs/HPhJT4RWBAsk1H6ZTOtw22/jlh6kr1lH6n1T4IEniXnX3/acFed6HC21NV2HtwehifJqqe1iI4Nyoxtmy9v3CzPir/vH7jqiUsEptySx+fmBF09NPfTyz6ifxUAKDiNvF66K5TXUX6RIalkCdD/a2LG+hjIS2fMrPh1i1LrEZUUnqqBcFI6paWpPy7N1qv6jaxkJkV93/oJJojI+GE2qcIa9B53p0DUhB14eD0UaxNjOKuyFRcyK5R779y2eqY1rwrzfnSMW9cnEibtWluYmFs8VupHUqlEM7UDLVv2NGhZjYhJng+DhrEV8+dwdT5D+7D8+ASw5tTBwPKZJsrHD0G6cTbFUdxP05n3oPId43TlSXSnixUuvtIDD8lDmJK4dLttGfYT8J0m9POmSbg==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(4143699003)(5023799004)(261009223027099003)(261021121427099003)(261021123027099003)(13003099007)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Dv1foJ2z4ficrVk1z/N+r267cDdO304Drpw45BpZfi0rHRjKcyl/AgOC/kWvH9RRHGFy+3PGydBpOfnAkw49oJJ+IMjuQAOyaqezeUVRHZDm1QEchsxUhFlG8EQoeHePqItzjcn7xNz6NQwv8KzNI+kDHKYAm10KbUmVh3OV4VJHdAnTS8v4lJgspOASGxkoAE0Bhv9ZqRtSXYeMyzjonMKvkyFNb/yq2mKXrSTQevHfLB8pI+/mm/WThaZFgdisz8QJ7/j3mBQPVCO1uCu0lQkyOSiyr/sjeohFGGCBCakpE1Fpdm0C4vOhK4HibD1P4MCujQ4UnYDM7DtSOXVHjPxwrS/+vPaIEHA+sCyypNF6e9fdEpb2PhebQlhyH65yBbBovLYEH16M+yQC4/BRCV3QGnlhZZ6IncY25VCucywwB7jZ+A3E9g/FNWfO+OPS
X-Exchange-RoutingPolicyChecked:
	bSHZU1exg4yGPcj2dM4hvAXA7TGvfyMn4g1SqzxKZawmLY5/lNn8Jel2vfJYTG49ntOO3LEA+172XXVD+OQhozqbBQ2wpO3oPXsxiSwW80EeeOsjWCxINVjtuTf/pum883Ky5hwD7JSRPtjPOqLC4Yyiv024ojHU4wgDU6iKTzTgBMyxLto9z6UW80IazbJrcvUMnzxbCW1wsFfA60ICrPa6W0vUi2TNd5THyOodbwn4c1z1ZZfIPFo0UZQXf+120bPSitk6HQp9NWGUBTYgVFbw/zs54KJPyg+oxBXeyXBHLd/0tJJ/eabSXF+Zo9lFANvAI0Qa60cVoa06ZWVm1A==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 15:52:16.5251
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e093bbed-8213-4ffe-f7d9-08df547a1180
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE943.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA6PR10MB256933
X-Authority-Analysis: v=2.4 cv=bbL+w+PB c=1 sm=1 tr=0 ts=6b16d633 cx=c_pps
 a=QZCRoNrmhm2x71JB/dW4Lw==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=gO1vWkAQAl3rybz1DQOp:22 a=NEAV23lmAAAA:8
 a=W3nyKcdgAAAA:8 a=sozttTNsAAAA:8 a=SJltmm8k-pek1eWUrekA:9 a=QEXdDO2ut3YA:10
 a=a2NxYGiWEDmhr8eO8MAa:22
X-Proofpoint-ORIG-GUID: IhZJQH_BWQ4spdiJuIXytOA7i4GKjdO0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MyBTYWx0ZWRfX3/opIAf2lEOH
 Oc7fdIBmf7htqFRtYY43b45EKSol9t5bb8zkdeuag4WTUPouV9hCdrpzsdDPz3jk311is9j3dLV
 FmJl+BI29WCe8EVpOMbCrRHslv/w0PA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MyBTYWx0ZWRfX/Y1XxoYJKrn3
 IwUXanN38By+gaZQl4HW4j79e2p4je1FY7erSa13lolEdMn+P1R58gbIvKekl1N0UDu/642UV2p
 mnT6K5vy33vgu8pfgZosvCA9YQxCX8UK8k98gFZCmuMtfEoV8K+Ln2M2FuAbqHX67D97tpmQxvu
 JyZep6Ennl4VZR4v/wQY6kisJPfPzGRj9OEYI6pTQhxa5luS3rwQEOMOM5bWZR7DyF3p+nu9YUX
 e68cQLFp64WtKAkWpr1ulfeycfRii4qiCCdnH/904HNfMbWOCEwB07DOkQ9DVgSdT73gzROdQYB
 A+9YKnPmJo9ayYwXlXsndHv7+BS6/8G52yJ/BLvnl7Kzsi69EUZiZ4LbyzKzdi84x+et61IGExE
 x1zxKrQF7t/iDIX8Gr+tLMcFdEddd3KWePC6NXap6tExpSZdJ4zfh5+sS+Fgk/iOM3Aw2fcWCMz
 hotTgLn1ehQE4EPA4+w==
X-Proofpoint-GUID: IhZJQH_BWQ4spdiJuIXytOA7i4GKjdO0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 suspectscore=0 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070053

On 11/22/26 4:17 PM, Chrispine Tinega wrote:
> The M4 driver disables recovery, but nothing reported a crash to the
> remoteproc core, so there was nothing to recover from. Now that
> RP_MBOX_CRASH reaches rproc_report_crash(), recovery resets the M4F and
> boots its firmware again, while Linux keeps running. The stop is a
> plain reset, so it does not need the crashed core's cooperation.
> 
> Enable recovery by default when Linux booted the M4F. Keep it disabled
> in IPC-only mode, where Linux only attached: recovery boots
> rproc->firmware from Linux, which need not be the firmware started
> before Linux, and nothing would tell the user it was replaced.
> 
> Userspace can still change it through
> /sys/class/remoteproc/remoteprocN/recovery.
> 
> Signed-off-by: Chrispine Tinega <dev@chrispinetinega.com>
> ---

Acked-by: Andrew Davis <afd@ti.com>

BTW, we can probably do this same patch to ti_k3_dsp_remoteproc.c,
although to test you would need Zephyr firmware for the C7 DSP
cores which isn't available yet.

(but it is on it's way! https://github.com/SenWang125/zephyr/tree/c7x-dev)

> Changes in v3:
> - No changes.
> 
> Changes in v2:
> - Keep recovery disabled in IPC-only mode, where Linux only attached
>    and recovery could boot a different firmware unnoticed. (Francesco)
> - Retitled from "remoteproc: k3-m4: Leave crash recovery enabled".
> 
>   drivers/remoteproc/ti_k3_m4_remoteproc.c | 6 +++++-
>   1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/remoteproc/ti_k3_m4_remoteproc.c b/drivers/remoteproc/ti_k3_m4_remoteproc.c
> index 4c46f4a25..b2a187ea4 100644
> --- a/drivers/remoteproc/ti_k3_m4_remoteproc.c
> +++ b/drivers/remoteproc/ti_k3_m4_remoteproc.c
> @@ -56,7 +56,6 @@ static int k3_m4_rproc_probe(struct platform_device *pdev)
>   		return -ENOMEM;
>   
>   	rproc->has_iommu = false;
> -	rproc->recovery_disabled = true;
>   	kproc = rproc->priv;
>   	kproc->dev = dev;
>   	kproc->rproc = rproc;
> @@ -105,6 +104,11 @@ static int k3_m4_rproc_probe(struct platform_device *pdev)
>   	/* configure devices for either remoteproc or IPC-only mode */
>   	if (p_state) {
>   		rproc->state = RPROC_DETACHED;
> +		/*
> +		 * Recovery boots rproc->firmware, which is not necessarily what
> +		 * was started before Linux attached.
> +		 */
> +		rproc->recovery_disabled = true;
>   		dev_info(dev, "configured M4F for IPC-only mode\n");
>   	} else {
>   		dev_info(dev, "configured M4F for remoteproc mode\n");

