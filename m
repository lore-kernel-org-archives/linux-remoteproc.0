Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245911;
	b=JJqXuiYiopcnAiUQ/9Q+WbTM6fVr44LDeJODHwZf/fpdQKqeRCuzyRtQWkvEXCrQ2vvg
	 kpmWaSz/Ghhy+EtT1oKCLfhrkQrZh3BEA2rxJWgHuh6zO0DypB9RPFFOMNDviPi9fRDoU
	 YBRKHGFkJYcdZ8Lh44nnds8BKBwCYnlE4Q5YdJ/84a0i1qLmwUl14cvkwGJLYCbal80t7
	 uTalk9i47pz+G3580rfVmt2CqbGYw4hcSDUNdxbzvN7E7CcqKTJrxfUoRlJsWuoeGtNpU
	 syL+pXwBVLoKeRuWp+g7fOJYEox/6OmR6mD3Q0BnxBijqj8EA8LenBSpTnJFTg2lwig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245911;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=f3uUJqRb6Kblbijns3SkDutslW3iQ1iStVsP4o/fgMg=;
	b=F/XMkiFCZaeUGWwiQArHRGyhtAef8qi995pPPQ2PFdDPEABzHxoDTCoBtnOn3byt/Kmv
	 4JOnPHjAvZ/BUaz6IjG7NCO0HZPI4uo0BjuZbAFAwrcA3+PFBBMAPouae2EUYesPCs13n
	 DYpUGO7W7dg0slATagrgL1vCvo9q7PEzhsIAxvHScZ/VTq2maFs3vDpSoFxVyyvTSI52q
	 q0ZYo9bEaRFDXBHhMkV75iyQaBe+qCVSRzcZzWnMRFFqV7wREc3UYhzw3pHLrGcxHM7Rz
	 aOeDL2Esdtf2kZVm/5YlklhwcBA6JGXA51DHDGUuAskgxED8K5eT87vZaPUr+PXEqEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FXX+rHV7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hX9BpnjM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5572606A329
	for <linux-remoteproc@vger.kernel.org>; Mon, 14 Dec 2026 10:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5572606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FXX+rHV7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hX9BpnjM
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAhCrO1889952
	for <linux-remoteproc@vger.kernel.org>; Mon, 14 Dec 2026 10:58:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	f3uUJqRb6Kblbijns3SkDutslW3iQ1iStVsP4o/fgMg=; b=FXX+rHV7s4pLVcJK
	dxmEY3qUc1XZZqHAW0ncMsUnHRHIP3eF6YESQNG1LUsaRgNBDNS9JiAhTePbL/rI
	rmxNsncjyKT6yB5+ib7ugNJ6CFOi76pAzRfXXvuX7DmjmMJdTLfEowxeYpVUIB9k
	IOSt6PLWL9yvInpvfXHb9FSNT1mx/08Ih2/nHR92KudYVKEdSfCXVsXOYKUjTOyl
	Umb4H7BY80BpjsIxXURIJROgenrtx9zaju0aIi1RrIxQBs6BZIszUkuTegXXjd8+
	CGkcONNd2cRAzqbCoFIyELXFSw8kWGHCZw+R6F6VpYidPumywbY8rN6AFVrHIQRn
	aAQgFA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu8cn6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Mon, 14 Dec 2026 10:58:29 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-550b1b21674so6866471cf.1
        for <linux-remoteproc@vger.kernel.org>; Mon, 14 Dec 2026 02:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797245909; x=1797850709; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f3uUJqRb6Kblbijns3SkDutslW3iQ1iStVsP4o/fgMg=;
        b=hX9BpnjM53w0WzjFSnz83zKGuQbH822A9YXTgXGO0JF3tX+aKSy97bFwVSOebAGo9p
         t0/VTdNfB1wY8QjrZsPGc4G+pQm8BzNYVbr71V9nWvjAbXDUAmZ4QJPxc533HukvxkLB
         KFxhyUA3uKP0DT/3HwPq7D7gzijqlSjKJ8zJcUPTRf7+MfYUzEWFFbu+SsH0qikKb1n+
         0Q6RXc7AbbwllgIkSaOiN4m4LLgB4Vt8jRRYW1XCCwoFED1Hm1Z4aq1AiE+SgkkN+pNa
         +/aHCmp/eZdBovGsMR5CGmxsSem0WAWtgZ+ivGY2s6C70bzER0+hbNYR3Pdjzquxg6v9
         Tigg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245909; x=1797850709;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f3uUJqRb6Kblbijns3SkDutslW3iQ1iStVsP4o/fgMg=;
        b=zEWS2ydaAjPdU7iL42e4yL1AcM6HzOhDgxVdsR1a+UHJCqBNVdnv/y/A9kbyV/UjrH
         2ZNkhspJNlWJnZU3cFbUzWTaCzOne/ynVte7mVoAMmnZJMVSu7Fk74up4jqb3oGgSiuC
         JG2U/B8vOaKlAGmENZ6AY3kVHI1jV+qL/JzFRkNGscPkIV47PvgDlm3zkVxmKjuDsvz9
         cg3eisN1Bzv5Tr5AI8vy3ZmHJjljtGF7w6W/HxqFRkiPreIV6OrglvrrJiYukEPwLFXz
         C34prOubTpvuLt1uNoauyQxBPB8kHpYxPb8BZj8cuRuKASqAStVOFyPbSUfVPAy2Gl5A
         E9PA==
X-Forwarded-Encrypted: i=1; AL+hErGHG7qc6QubL01yMYzTPUlcA1pIP8TYUPOJTsvQruiRXbCQqhg0VXGVoKyaB7DHBfzHAH3CucVD7IiDPj9WKVVD@vger.kernel.org
X-Gm-Message-State: APuU4Z8e8wyAakTIwPsA+3F8jDtPVnqoK+nItRn7flwpwNtEZJfFmx+r
	8iINY1GQRbrgXrQF52T1gCmrhJFqED+nULuQ2t7cvOYrEvR6YMGboBNIaTc688pGmE2Ab/RmCil
	+dniM/pPvvDmGlMc/Jdvd4oV5IkDRTw31KX0wGGR1gIhXB4Vt9dJnGyacmEShXmlTpNxilvaH
X-Gm-Gg: AZFdTZdxwJ5hNARUuJ2wgdHjEd9zIOxGSDVJifaJIQGNZ2tmgKvf7GR+09G4BQjUBkO
	2MO0yDb3yHI6hgWoO2DxkTXk0ll1uGWSuY3krBLCbSUqoyNBsr50WzVL4i6uD+FOBlhG1KipdUt
	saN42L8X1DCowkwzz44BvIeayCBINGG6KbapUbnc68eexkhx9+E9hboC8bKwEWjInUNpsChtsMK
	nxKQKWTq+EYp4EVG/UrdfnTuRVGSPAs7iozJY7iMyjd4j8hj2F/5MSDLOwaCexDtupJaYeWpoWn
	um7POxfUKC3cxg2stwmCRP4z14zIoWHdd6JSuWP8rUE18K4cT19bJr5P1HHjU+EC9OGHhvtNZJL
	IOveSYx0jHqxPcC8rc9IOhRWDwS37/1auzK/Ar09H+ELqCZtUPf17l3bdTk0+HlxRdYzGlME=
X-Received: by 2002:ac8:47d7:0:b0:55f:5a27:cf07 with SMTP id d75a77b69052e-55f5a27d000mr89162201cf.1.1797245908866;
        Mon, 14 Dec 2026 02:58:28 -0800 (PST)
X-Received: by 2002:ac8:47d7:0:b0:55f:5a27:cf07 with SMTP id d75a77b69052e-55f5a27d000mr89161911cf.1.1797245908464;
        Mon, 14 Dec 2026 02:58:28 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017892b7sm163687766b.20.2026.12.14.02.58.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:58:27 -0800 (PST)
Message-ID: <71d90d6a-3f30-4ab3-863b-47fea07fd536@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:58:24 +0100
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
Subject: Re: [PATCH v4 7/7] arm64: dts: qcom: sm7125-samsung: enable
 remoteprocs
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Stephen Boyd <swboyd@chromium.org>, Nikita Travkin <nikita@trvn.ru>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        stable@vger.kernel.org, linux-remoteproc@vger.kernel.org
References: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
 <20261211-sm7125-samsung-remoteprocs-v4-7-6373edc3cf60@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-sm7125-samsung-remoteprocs-v4-7-6373edc3cf60@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX2C39xqFanJYk
 ojLbZygW+8gxEPjiTr7jr1YyiyhPz7I1F3b5WzduaFz7MPHPhDyQ9INzJOQHg7lf91n44mYcvKG
 MrqPtJabmwLQ4g332m+UolzNcXVAhteECGwcQLjTGh7p19paRtGi3AxLxz5KnB6+AWxq+o7+tlv
 RKrHneORZBnVf5oNeew9uOXL4+AwS3fPO52sVNJ+j9k4Hmi3dxK/9gadIVUwI6j4nRtueUC6ReL
 pv5lGGadKd7uloSBILJVmmkw6Oc3nvl28NSakzfqO+qgrIEU8eQamF8E0pXlsyI0cKnSPL3XFCU
 R+/AqsebE6tbV/mlPAcEvE1xAKo49sRrwP1wLjstfp9z1f9XETNqoGDPcTmRbc1tnsU+j3X2d7Z
 JVCTq2kRosCfDFWEUsrVh+AXJVnyMgVk6UhzosQp4BI8HkJdmfrArvFR2JESUaG4cwu2dC+Mlxa
 nqXkLGUTS78QifTLfKA==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b1fcbd5 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=YzURGcWesGG-5-xJePcA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: Z09RU31VZS63NK-1Q4uXaAaCRZdlzP3X
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX176zsLqgzbMU
 oHg8zi2X/vkpo2+UTDZ0cvj9HEYLbJQAjo7fIoi1RkqIBHk8MzSw8yaIl/uBEBTv8zyQ3DNdRFA
 Tm9tRvEodPYpo2nEUVgCX+IsMcenpB4=
X-Proofpoint-GUID: Z09RU31VZS63NK-1Q4uXaAaCRZdlzP3X
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140043

On 12/11/26 5:48 PM, Erikas Bitovtas wrote:
> Enable ADSP, CDSP, IPA, MPSS remoteproc and Venus video codec nodes
> for Samsung Galaxy A52 and A72, and list firmwares needed for them.
> 
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
