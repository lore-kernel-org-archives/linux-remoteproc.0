Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434737;
	b=F56p4sKdXny9rOuRjQf06e1vLV8oMA9W4/8wbIQXkwC18C6KBh0fMdeRh/MOMmvDMOMC
	 m6WKMteUjn3a/VHgAbrB1VPEP8T5LIdNaRhL51AwO5UmKWLN23qBu9yoAAYRJYxYLfrnT
	 MlfpWvRXXBQk2qzmG6T/RInqDFghStqhbBkTPN3b+lwlGdt94QQubm7Gz0+BJ8zDTVBmZ
	 xfinJ3pfS+geeO7WiPxg/dVcU59dqzZzH64aHWA2k6FZoHq1ONQYkW2nqr/dN9hcBIyfG
	 zGM58G84wDbR92nxpLUvfBXZQvDsJOO4WS8Z8ENibpfC/JkjLuTBx7cjKVC3VBwqa6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434737;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HNNmbP3JLizugLVCM2qwy1uRJHdu77YMYKEoDrxvQz4=;
	b=4MYV4I4OGi4zw5fx8s6aD4sPacXMvXJp3VTVOpRDJJRNXKqGnUm+p6zPlGpyYyobhJ77
	 7Z2ehWtaqEvOCXiulgG1uXCAf60CUMcExrwaKBRANA0KRBZ694rENSKrQWUJTa4Yp/krl
	 ggkMQT5AG0MJiCC7CtiJLSFJFJWEn+rsJ6igISWxbP4lL+DsT1iWxhbVKA+f8a5npwN2+
	 7m0s9o9aqNY3Yvr9TEfnFOkkCezcvFQ4NM0TGtzmMQO48EQcZhxu2NRuXIIVoc5sjWsC0
	 AkK4PtuMIVyN+ZgBvgVY1dk31Bv7jCmolp9lAK5NJyzTz6G6Y93JTKUgQauxD2nBk6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oPW85ilr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i7rY2Psx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B4D3606A327
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 15:25:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B4D3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oPW85ilr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i7rY2Psx
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb5IE3380494
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 15:25:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HNNmbP3JLizugLVCM2qwy1uRJHdu77YMYKEoDrxvQz4=; b=oPW85ilronEZZeEw
	gBO4MIYq3T/0sKfQnpQgxHqRI9YgKFLKtAAFKekRDrkeeq/U+IOEIYp/KYc9cks7
	Fr0p52+/VwjBJKjBv5gdRpuGP00/I2d4s2SyeOybPp+xL2yfkigsJev4ykXMTZr7
	zfaNbNtLMpG+yOUygspCeoOfUWAoii0bxJ6O2smxJCK3gADTDBj4XigobsAtWWeS
	7HNXlnvEQY9JjpZaJ1UfvLGUbw11pQJnm7Lj0DfBKniCGNvXNXVJkQ0SxWqYEcew
	mkEiq/SBvUfQVGv6QQkkdi6bZoQM75EB3tUpEjsKw2c6/VlxXue8535NRoowREz8
	5LfXAQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a9rcc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 15:25:35 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db0636d859so122900137.3
        for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 07:25:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797434734; x=1798039534; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HNNmbP3JLizugLVCM2qwy1uRJHdu77YMYKEoDrxvQz4=;
        b=i7rY2Psxa02i49LEcZWsVC42JNZQXYUeWGmNG4rOAtPNYhfWJ5axVibCigegm3Grvz
         /+Q4zCQczKojRTKJF01B7YnHkfBrtiPTuti1YTqLZTX3oQuFGeOCOWilgRLKVdmNwmZm
         PI3FkniUyXH9wSlF4sA2eD6apaEM6UqKqPVY6RUyozUXO2tn8AKDoB/R0gLoQ7lFgWxn
         F9RXPnL7+UK4Gz/CJuCGbDqdhIsVBrYbzY7bq65PICX5rjxWvQ/KwiIlit7V/UgRUhBb
         BPEm9sZvTtDtIKxFWAdT8pHVwQo3cRdpvHW0HTeXu9P1dwow3/Emb3xaRL0WvWqqUw/0
         u3DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434734; x=1798039534;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HNNmbP3JLizugLVCM2qwy1uRJHdu77YMYKEoDrxvQz4=;
        b=wh/tDF/r1/59WysZhRwquu62HH37Hf4rrgkmd+qiseoN41h8Ix+LnC35lzVLVl7n/0
         0D8pZkRtny2U3H3HhzYptFagPAdc7iA3K3ALeCL8Q+iaZvsSsN5g3deMdBRegV9oA4XZ
         v+Hbiqocoy+1mkmXUwEgEDd3TWKMIimjY8VNMaLVIi2YfogeB4J5nzmUhSupNAPkPKyP
         VuHu/n2FXT3PCtHVy0slQby2H6Vh3TwA4bDnYR1Qb68iGrHTveN+qFo5738Fz1djpgQh
         eX+Askxv4RTeOIuiXiYvLo1vaQ/zHaVEM30q5Buh1GeplX1e+8gIC9lZtCyMa7AUZb93
         eJHw==
X-Forwarded-Encrypted: i=1; AL+hErHh4IgTRbchD6fiXy84ooOQTKHzYqVLrtUyewNtTmiRoYYk0h2+hv5Ps1y9r7kdEaWMJk6EzHjUKxg7rclrvGK7@vger.kernel.org
X-Gm-Message-State: AB4q+uFCwLGgu3eSSUdGpC7yWWM49h7wrQbh8v3Wjh/BM2BO3OBRUdSl
	WWGXNVVcF3BO9F2aMt08jFRxQW7p9cPdTZHyCv/Mtf8RPUzRDWc+smJ1EDB/5BDTAlZls/Pw3Dy
	XH/iWLe1PkrpXL7uGktQSY5JZHWVNqOVHZtIwu1X3Vkm6PDIH/lr3ebiJ1s5XwYXjo4jygliH
X-Gm-Gg: AZFdTZffMYDrpBIgAAgVWN1MHK5G5bzB0VD3Ow++woCP1JktF8Mel0y0TLGfMAU/PRM
	ozI+sZ++VijoDX10PioEDF+n1ab8vgAmEpZvJ+EhmKY4I0wdzjJVEtd+o3Sbg67j6VJchgbkEHb
	E3m8kZj2i62p97iUngiFs3X7DMQJLNyMMbq6ENWl1tsA5U1UcfSquVtaL7Qns20a2IhnPX7jdw6
	raplkz12SS0+QujnpBSsfXS/FnfagUjUpCGMWBbaTbfMYP30e+FEqxxVP7E6JJGtO7LfSMM0J0P
	UwC+Ua6qlRqnVDkXxb/rZvnMx4Lnj0CdkE+3RCuEVWIlBid1iTImt4qWyC7ZO3c6Y6WEAVlwt2H
	bj+wC7uSO9aLXzZ25HlxUBITufWRPIl/R8d/YTQd5Id0rAg/TNn0yBIBrT3YyyFfu5uUNAhXs+3
	WE2WTwEw==
X-Received: by 2002:a05:6102:34e4:b0:7dc:1ea7:73ac with SMTP id ada2fe7eead31-7dc1ea77a81mr674308137.0.1797434734506;
        Wed, 16 Dec 2026 07:25:34 -0800 (PST)
X-Received: by 2002:a05:6102:34e4:b0:7dc:1ea7:73ac with SMTP id ada2fe7eead31-7dc1ea77a81mr674229137.0.1797434733723;
        Wed, 16 Dec 2026 07:25:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b28675sm1855824a12.20.2026.12.16.07.25.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:25:32 -0800 (PST)
Message-ID: <3fc2b7c0-0e5e-4c99-b592-9dbf91028c94@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:25:30 +0100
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
Subject: Re: [PATCH v5 0/4] Add Glymur OOBMSS support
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
References: <20261214-oob-support-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-oob-support-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b22ad6f cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=9qJJKydTBXxuUsxtbRsA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: v1T-C195Mxl6bx-i9cWpGOwcflTT27Q_
X-Proofpoint-GUID: v1T-C195Mxl6bx-i9cWpGOwcflTT27Q_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfX91uLhOCurK8V
 lpqFzKfhQgqZcO5gq/S/bS3APH0pkfEdNWjr6R16Hg9i4DHHXaB6cldDNaKcAuLIZNrvWv8Gh4l
 UG8Vnwtir/gxt3oZef7MUOQDSBzPgXY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfX1XXYByLiEiLE
 KRZzQs0oqN2NoNDUMcYcs6iLIcLXMyfiPLdo67ygk8ywg4QNGnC4dGGxFq9obyzViAU9wxd75S1
 XDNkz4ERu1+2P0EnEd1bGXaT4VtM1C7Ek7gNoD89jG81USfgNP8v91I9hazXXGs4q9c8cd8ZV0d
 GW5mym971UFbpIwm0IqRjKyPTT8xmpf4pj0hn3D5kNdNKtA13/YobiUXNqUtw9gsBfcsVz1ZyxA
 gLRMot3cdmijh0iMC/uk8N5iUbF823kGCs6pKaWrh9JC6wwBNxNrCUbny/TWK9h7wT+loV16xFI
 LVSQFNGSDF3O+hNiOIoCwIn/xJSn1RXt2juuwSB+YuPYgVGVNCF32M6+9dHRaJjipv1lCj4woXc
 DALPbgeUcSJJ9t9JtgYimhLiJ/ibw9gOm4P/2q1k1Io8seMv2TuPVnGBzMPWs2X7Ue7nex8TYkY
 pOpNvUB3y5bMaJqH46w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160061

On 12/14/26 2:10 PM, Anvesh Jain P wrote:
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
> 
> The primary processor is the Out-of-Band Trusted Execution Environment
> (OOB-TEE) processor. The OOB-Non-Secure processor is an auxiliary processor
> that depends on the primary processor and cannot function independently.

I was thinking, can we reuse Shawn's work here and just plumb
the driver data in?

https://lore.kernel.org/linux-arm-msm/20261201070137.360878-1-shengchao.guo@oss.qualcomm.com/

Konrad
