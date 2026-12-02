Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211442;
	b=b2LOkWMfpC9iQhChArh14aODA7ZE35s/fK0kRhitayR9yEe5roc+0ZSJ1ZzaUwnp/Fxv
	 bTdT4m2a3u5uxyuuo/2O9hISkWA0nHCS+nntP6V42Ri+zgccc1At6UG+xdm5SjTjbtFWw
	 +l4+qAQ1+7rLmWLnPujY4DNh/z8BNmAmgJhKOLiFx4ZkZeD6oPLRpB8cLdlSukZVaeUmA
	 Bvx7y+IOVvJONb/tmX1HwlMM4DGQJ8zyXbteF+QcNl3dQpO/E2Z0narQy6MSI81JMDh/p
	 n2d0KWTz3/7tZUI0JVpeCBfWBUh4bnF8doAjPX/Bk7J6FGr19VSepq9ioK34Y6qtivQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211442;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rGp//8hskSUtH5K7Qwvv+HL9n8omOu36G8W5ZGFnDCk=;
	b=2dvphxb6i+2k753a8Zbz7joZz3eInLMj/M8Q34F8KBdj7txCiYmuc4F2zadtf+cdYHYZ
	 vjDoeKmqQpQAAXhVoG4W3C95PXVEd74s7bASm2nGGK16aIrfdpMEajH7hRYNQcv824mMq
	 9S3JeoFEfZigmI+PuvYJKUHvNO8a+SVMmI1/9FjVc25CyrrNK1JAjY5PA+dRecplEgAVp
	 fH0IX1NNBaOS30sVhx11HgQLtmyhFBGGqDrSZEQ+PDSty1rEBymTJrDv3PAZkRsVeKY2r
	 B2P3E/Qu2i8QYevOBFlm1DC7zX/T3+fr2BeREru6l0ISsNkdwdocGkOqtuVDOisEELA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="aTW/jYZA";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D0eNXKec;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01DF6606A32A
	for <linux-remoteproc@vger.kernel.org>; Wed,  2 Dec 2026 11:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01DF6606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aTW/jYZA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D0eNXKec
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pAti2383069
	for <linux-remoteproc@vger.kernel.org>; Wed, 2 Dec 2026 11:37:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rGp//8hskSUtH5K7Qwvv+HL9n8omOu36G8W5ZGFnDCk=; b=aTW/jYZApDyA+Lb+
	f3ObhqrtpuAnAUuoz2INTsfxQOf6hmxuJN223Vctz1sG/mBFdUnxqU4sPLjiUykR
	n20OwoVq3RdzKGQbLIz/IPaF5ZO13VpNOv/9cWhpdQrFt2JtCNOU5CAqmTLZmn2j
	YTcXyLHnwsyjI0abLDEkZlrJPbvv0cgxX4opQsCVQqGQDXCCzhvqC8g7wuag5FYK
	O8U6To1OpI8ILRSNlk3c2FkhDGUZqi5uov/07n3rhNjy/KrTvYu/fgO3CA7EztmI
	smo12NBAU1jvqygzTgDix5khyBMaEjgD1NVQwbownJ9+lPnoxdy8Bit1IR6rtTjf
	6gIZkA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9k4t0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Wed, 02 Dec 2026 11:37:21 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55b9c41fc3cso34108641cf.0
        for <linux-remoteproc@vger.kernel.org>; Wed, 02 Dec 2026 03:37:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796211439; x=1796816239; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rGp//8hskSUtH5K7Qwvv+HL9n8omOu36G8W5ZGFnDCk=;
        b=D0eNXKec8JmDqfFXSIctmFLwQ0ze8YURS48TRktmfRcJZ3w1ZQZb0K3/+sg8r+CeTX
         pGsX2GRjXnJW3x96DXXlnzaUQNVJ5kUIZj4OHQ5/0T6OW/Zww2gqjAZrcvj2DCnEOusj
         mzIKI1qE+cgajIQQaxTF0o1j5N4OwJ+UT3h9Q3u7cvbBrHDOxVIx1jp12tOBc6qBczO3
         IRS3ZybVk34eA6jyVUr2uJVQrp38IDIn9BciGUmyZxJfysPEf5zVq9+fUe3Gxso3W7wQ
         YpankDHqEtbhmeHJLKxNllpE2FtA3XaCkkMVVMd1ecs10qItW1sSVkgSuBGbQvSvBqDf
         zlKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211439; x=1796816239;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rGp//8hskSUtH5K7Qwvv+HL9n8omOu36G8W5ZGFnDCk=;
        b=qSa9ukC7RX8lqsoj6lTnbRYncTj92S6h2/7jx8C89S4KietRVa74/FCwF/CT2WUNuc
         upUrrNA9jOj0UYgn+1iGXiuDr0ZsyV6Zh9mkiBDzttJB4o4vQImOnoAo0mcCH8GE4KiY
         O0IYptlBFVmN4HRMY9MVaoFWt8fVeA7BRcR1OdEfgLemVgP+ivQqjYUcTWKTdq0z6/Pr
         llj0a6t/wx3srabmiJALb9a/z91XNP6rl9bA6LDqteBPdmB8cIMtrLtcDexykb4i9Gw/
         OLW9tY8Nc+zviCHsKgqUZo/olJ0f+yewZb2h0cgeX54e7lljOe2n/8a6m4OZVr0nvGwn
         kMnw==
X-Forwarded-Encrypted: i=1; AL+hErGtEgw//7qcgOz2PpmmO3n/vtY0Y+QNlLArhsvywOSNXTovsXAgYbBzohE5QZ1tVHHnCeSa3EEc/gCUqzLy5WLv@vger.kernel.org
X-Gm-Message-State: APuU4Z/n/C2N1/MwI7EeIJYUssV2Wz+gW115nIRU/8Aih13wVmTgVAHI
	1D6rh/61jkxfZzupuiKDhJw/jeCDTXr81UP3KN9TmjnFbJFhEp9wxI3Hk5JHLJcddO/g+7qXBbX
	HyGCYsxpxZPjtzAtlee4dFj413UvtQyYjbwXFXV4crsrctDvvw/Dltr5gHvwOhBOWxTsloJ5K
X-Gm-Gg: AZFdTZfANkcOkAHSgzyrvO4Y5Uo8yPuo7+eoBLUmz9QH572qmT7kGqoTZjMLjj4eUYg
	NXDcwDECpbHNx7obmSq0jLGov6f+a4rkvHbo3q5tshaNmim8Cmn9FDPbT55jm4iojp4DKxVDnjR
	u7kDimrcPf4HE0CoPbb3C602iLnX1pkGUBBRRnkmDzoecJm8/iUJY51v79OcXI9apRNEebEoy03
	9za2wdYrM7CEaCQdlnpBES6eHAsVtIylgEIJd/pd/AUganqefN7MMOVF0dQz48UWZX2wszI2elE
	7w7Habjoenw3XXBCT0T7O20nwZHlyUKOSwhXwlDZsKneinq7/uHZzlIAy3liOTJZrd3C5Agt7u+
	L3xtltBXyLZGF/OLDcOBw7/Obmoa46ToYpO4DIDYCTfGn5+7653A609AOees7rQqusBrBSg==
X-Received: by 2002:a05:6214:4a02:b0:921:38fb:3be7 with SMTP id 6a1803df08f44-92138fb3e07mr908700666d6.2.1796211439335;
        Wed, 02 Dec 2026 03:37:19 -0800 (PST)
X-Received: by 2002:a05:6214:4a02:b0:921:38fb:3be7 with SMTP id 6a1803df08f44-92138fb3e07mr908699796d6.2.1796211438809;
        Wed, 02 Dec 2026 03:37:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01ae8sm1403872866b.9.2026.12.02.03.37.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:37:18 -0800 (PST)
Message-ID: <4aa6e429-edc9-47c2-b63f-13fb6f34007b@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:37:15 +0100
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
Subject: Re: [PATCH v4 0/4] Add Glymur OOBMSS support
To: Anvesh Jain P <anvesh.p@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261126-oob-support-glymur-v4-0-ad4ec5dd4b0a@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-oob-support-glymur-v4-0-ad4ec5dd4b0a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b1002f1 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=kGaQliG76vO1HCYMjaAA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfXxbyqynlDwsaj
 Jkk4NgF9A5xM1mc3238zu43kL1PSJiCp9jxEUvbFDXSWKOuLySaHMrO8TPqDSuRlHcWMd1cyRLn
 HTXRwbN972ZBy9dxgcvYVhhU3sAlwXA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NiBTYWx0ZWRfXxAgyo1V6X78a
 EnYsbiHXP6vV9QgtRXPmXXtyAfJ6nZ+oAOZats/chrVUflOSWthdgJl26ApFYtRdoxXeKFdJRzn
 KwdyOqEcGlRh2waqWKDczI7C20eOsdryfYJvKeFcDZEgMGqQXR9wb8rC+942k39sCpHL6YYgCXv
 AeTHFKRGgyRdTt+HSX0yJVxl97jAT22VKFb1Fpc2Kr0e36yKAxi2M+gVilIMtI44NwfdBzANYLo
 ydVlKgmkyFvk2Oen+FSEDFiupUO3lK02B+Q32GBoIcIPferxz8YA4X4aPt8wVOCkQlKKHLxI3JM
 42a5XFOGSr+7wQjj7dd93az7rbbW1H1rFNh4MYA2XyHWXl95X1YGJn26WVKsIMO4gC4NH5ULeyf
 e6HiMq7ao67lV02kkmPwJZLlZChnPqlDSGZzndCy3exlN0I07d4RKN/xdP7htYpq0kirXmK0rGP
 1MvGhSL36AWS6iZhn8g==
X-Proofpoint-ORIG-GUID: tIK_3OFouphE82age2S4Nmy1vn9CaSRi
X-Proofpoint-GUID: tIK_3OFouphE82age2S4Nmy1vn9CaSRi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020046

On 11/26/26 8:13 AM, Anvesh Jain P wrote:
> Out-of-Band Management Subsystem (OOBMSS) is managed by a common remote
> processor and consists of two Zephyr subsystems:
> 
> +----------------------------------------------------------+
> |                         OOBMSS                           |
> |                                                          |
> |  +------------------------+  +------------------------+  |
> |  | OOB-TEE                |  | OOB-Non-Secure         |  |
> |  | Primary processor      |  | Auxiliary processor    |  |
> |  | Primary image and DTB  |  | Secondary image and DTB|  |
> |  +------------------------+  +------------------------+  |
> +----------------------------------------------------------+

Sashiko has some lifetime concerns

Konrad
