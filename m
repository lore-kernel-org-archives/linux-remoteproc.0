Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832888;
	b=drMoTeF7mBP564V3IzaFAYtYt997dPNUy9nYQqUWjglCiAL6hPangz/go8wB4lagqCQV
	 zDipB/+W/xzbmRA75aQxYAJv8Z+WwMH6zzCInd0tMuOQIoaUBgldfOg8RcfIUBCVRkJoY
	 nSjy8ReYM+LYpW+QZUqcD++aY/PXEWE2KxT+2efi+eyLTb2buCCHFZtqqmlUQFb6ojJEb
	 vV8FDVp68LefLxm/s1PMdsw3oqK73617yoddUo4LIbUwXfRGRZS46FGPtMoXYXlWDdz1D
	 tW2WxYAVWGcEUnLQdXS+AoM5EITMzN1ebVag1YM07Xo5OEcjSUr8uvGTYMOLnsKtyPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832888;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KPcBdRa48kHE07gXk8wLFdWNH3K2+BKykHlrV7ul98E=;
	b=g5/2A9SZu03Mh9PA/2UZmILhhco7AoP5ydo6FD+MqrUXorYkyrCpH+a60SHdtDPmiFBm
	 0qjcaLd1TtOlEpE0Eyfublu7Merb4MXT5KLv5Siu2gcZBXt0qY0LwgENfv5Yc1k8gLDag
	 ya/SrAAeRHAmihsEZyxev585QcKeSNSgZHs7x3HvNoDO58P3BFYKMtCGN4tL8YhGn6xNr
	 k+inB/ZqGrZPBnXh9eOVQZjLGmTw+paSFdl8TxYR88r5YyWIoVwROmYInjttpD5JPgcn5
	 1+DwuxuA+u9+kw93IdAvO88QRif98v17E1HeJfcWEvlD2nUtGPnIm/HCQlig9lReHbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KmVdg3AL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SOL5rUEx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FCAF606A32F
	for <linux-remoteproc@vger.kernel.org>; Wed,  9 Dec 2026 16:14:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FCAF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KmVdg3AL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SOL5rUEx
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FgBlu2095808
	for <linux-remoteproc@vger.kernel.org>; Wed, 9 Dec 2026 16:14:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KPcBdRa48kHE07gXk8wLFdWNH3K2+BKykHlrV7ul98E=; b=KmVdg3ALAEkG/mMB
	rachLe0KzpUwd3DAUF47xk+XVRwjPwCOSmEm8mQ8BZn9ETBG4oOX+E848eyGSL1d
	swUf9fKEQtRHl5+hYeelWPTkEm0jMVCw3CkGvOBq+yhJoXJf+XzVkqtMEzc/S93B
	omk4p15FqBIiudIoplAWdYgAkxOrEJOQrVkb9DcJZcM++ErQM1CI+TtQqkoPhLtK
	+6gf78uFgSmMdO9t2r34TXMLf0mQ5fT9Z2eGpGUnm5k9VJe0Mk+RZZyA5J6FCObY
	3FsmuofC/2CqWvfiJPeBSJoE9D70F8gMgIkvT72LUUax9qm/V5mYY9ENoWVpey62
	KIFfGg==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8muge7p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 16:14:47 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e0a790645so21945241.2
        for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 08:14:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796832886; x=1797437686; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KPcBdRa48kHE07gXk8wLFdWNH3K2+BKykHlrV7ul98E=;
        b=SOL5rUExujlIzaJ9Wkl1h22qpbd5trjbat6T1vKhHcFF4o4jdUgReYkPftnqGThC+C
         dnQwFlXrl74NSS3aX0Sblb7j1RMrVA4VJMo+5fXRAXxsFtG6y9XRZE5E+Baga2NEcn3c
         g0dvsyegKZJGG8d0jGuMsQXajXhUhR4uLgWqvBHgw5oKPXhqCBEbiVPIJR6A6kx72smr
         1Cq+WFrdC+p9ADbVkf42pxxBbeVBhLzp96QMrZb64Sd1bfTjas9mWnDgbNVDgvJo29i3
         3JHaZ08S0qJToHpGImpjz9iwNe0NmUUr7+QhSFxWI/isTq3wQOvuoE+ucF4m+BzlW3An
         FJBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832886; x=1797437686;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KPcBdRa48kHE07gXk8wLFdWNH3K2+BKykHlrV7ul98E=;
        b=y/TYJbqdR5QHtncPh2i2Zzvq00DAkfL2egFxkz9ThTCRa+6bP6/rgfhEWLJPKC48gS
         7o+r+hbFjzGSEkgrb1NkPJMvlOiZ8KBE7ojZ6NFdhSCCiDP/L5+dySY06pNsAU1TgYR8
         tI/e4iXc6jnuJOOWF456pZ11tueGngMc2ef9hVzN48ArXjEab+m/ihdPoGwI8+JsDoNg
         OqdbksBVHiNZ35EjUt2z5Z5lIRhtb33Am/zkE8lvrVr8aKGLRCA6ZzQrI2EGxHQanehu
         857OSD7V3mfeh3rTSi/n6PYhAtwjoaSoWhCkuwhFWCQYGW7IdpH8MT0DVxWq2KwORcM+
         24KA==
X-Gm-Message-State: AB4q+uHrOVbht+cr4tbvDR1qoENvhOuhc2ri5nYZYZ3TIDL/yKcTDW9F
	dDv1Z71j/k29z65G2ihc5eddaw4xKDXedyA8gvwJXMeDW5HZq/1efXR+mus2CE0yXqtCvY6kmij
	n2+9AbetbkrZNI1aqyD1ZCKiq2wuvF4dlI3qOLSbdgvJg3ke+K4tqgoDx02HEvvJ+NWHKpsV2
X-Gm-Gg: AZFdTZdSlrPaPzcPNRxKEIczG+Nr8vDd+PYTLRBgOO88DUBEa57xxLNyjUrWir0Luda
	BlLrcWckvm5FA1Kbn/d75UgFqoHW4XSNjRAmpyt7G10svsodJZkehV28Ix3xdtu24sjBZdPJOE/
	Uat1W5xluqbeV6r36oILf2X5gdbFOYyGwqFSVbo3I+6+uLv89Wvw812w9Yksnm7bj+PuM2Lq/30
	wOIeEMCZgsekV8l5z5ZJLeJmkMD24aX0n4dPeLIWQQsEbQ0EFJw0TOUneVAOhQu9cgnRd5sIGoS
	VkkU8Z3k0AIGk4syoM6A87oX7NS7lSc5dYSnRXdk5/RpTSUJwhXelE8zRalnHEIgi70nDOZvCru
	nvyIAPd2XTHp/kvTadDUWQrzT67lYYIdeDAFOeTLd0xZ0w0H5uyWJcukXh1FknGXS1NoaYQ==
X-Received: by 2002:a05:6122:290e:b0:5f0:4bdf:8088 with SMTP id 71dfb90a1353d-5f0566112bbmr1108622e0c.2.1796832886253;
        Wed, 09 Dec 2026 08:14:46 -0800 (PST)
X-Received: by 2002:a05:6122:290e:b0:5f0:4bdf:8088 with SMTP id 71dfb90a1353d-5f0566112bbmr1108579e0c.2.1796832885817;
        Wed, 09 Dec 2026 08:14:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7ce1sm91426266b.39.2026.12.09.08.14.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:14:45 -0800 (PST)
Message-ID: <4e5a3fbf-0056-4645-af2c-da32afb54aec@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:14:43 +0100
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
Subject: Re: [PATCH 2/4] remoteproc: qcom: Fix bounds check in
 qcom_pas_da_to_va()
To: Atul Akella <atul.akella@gmail.com>, andersson@kernel.org,
        mathieu.poirier@linaro.org, sibi.sankar@oss.qualcomm.com,
        quic_srichara@quicinc.com
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261106184312.100-1-atul.akella@gmail.com>
 <20261106184312.100-3-atul.akella@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106184312.100-3-atul.akella@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b197e77 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=E4ycadI1TCjYcBWHacUA:9
 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: 8OpaRpn14ICEbizRUfaqHnsqZrsZuBvQ
X-Proofpoint-ORIG-GUID: 8OpaRpn14ICEbizRUfaqHnsqZrsZuBvQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfXzEVGhOqETyB8
 QUrcr6h4N2CV/FSAaVQS8bEFE+Orsl8Zjj/LtG5koDKFJQdZBDEZ6dJCN/1UMdmqM78tueAnhuX
 YsUXEc+wM5SCUnV4zlv092DjpSXgCqs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MCBTYWx0ZWRfXwvJtF0r8pqcQ
 8fSMwlrevxd0n/Pks9Z/0x/UDKjBoO3//TAXNPZG0GaFMOKZHdeUVlI8aVtqHyGdexNXyvnOhFp
 52dUVg8sCICguMgE6/XfPCgwDVILEDKNRZCr0uPVgPhuFBUVvJnhFlYa8je76knEYv1lqdY6HoT
 oM0DLsQ/m8+QPG5yzzh9cAV0zcaI/EYxMRbLFF+WgRJwT0V5+Pseed1C86WSq7qiE9BbUmIiggO
 vouinWebw+OxwxFvFEMhjHzu56a/uzZlJ2EpU7BUJuuq5yH6UTL7BXMERApkzwniDYE2XuInam9
 gk/ioBwJBj9i6aV0xmIhIMxhO6KSp1cdi2GiOfG2HoL4lvUR1OLXS6BhykC95+gYYdtIsqqPw3d
 5FSe5o2ECWbYlyXsIQUKfoTBm3z9osp4AluhGAiyzUSP6/789f6oPDPxhzEtKdWeyV2/3inTpg6
 RqUpj/J/0M78tOHQT4w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 malwarescore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090060

On 11/6/26 7:43 PM, Atul Akella wrote:
> offset is calculated as da - pas->mem_reloc and stored in a
> 32 bit signed int, while da and pas->mem_reloc are both u64.
> For a sufficiently small da, the 64bit difference is truncated
> into the 32 bit int, bypassing the offset < 0 underflow check
> with a small positive value. Additionally, offset + len >
> pas->mem_size can itself overflow when offset and len are both
> large, providing a second bypass.
> 
> da and len come from firmware's ELF program headers via
> rproc_da_to_va(), and the result is used by the ELF loader
> to write firmware segments, so a malformed firmware image can
> cause writes outside the carveout.
> 
> Rewrite the bounds check entirely in u64 arithmetic. Reject
> underflow before computing offset (da < pas->mem_reloc).
> Replace the addition based overflow check with a
> subtraction based one (len > pas->mem_size - offset) so no
> intermediate sum can wrap.
> 
> Fixes: b9e718e950c3 ("remoteproc: Introduce Qualcomm ADSP PIL")
> Cc: stable@vger.kernel.org
> Signed-off-by: Atul Akella <atul.akella@gmail.com>
> ---

https://lore.kernel.org/linux-arm-msm/20260921-b4-q6v5_address_truncation_fixes_upstream-v1-1-f19b4b947bba@oss.qualcomm.com/

Konrad
