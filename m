Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900379;
	b=phs0Wx87MjAZAQJmGbXItDkr/ehYLnTTXKoKXS0CU0cVob32slFs8ppqQUuOQn2GE4oQ
	 e/4LwoET2V+EXpN4InZaZ94MoanBXNAkXGXt2OeMEdd5FL0v6V7F8gVHdAL5AGTgBDmNY
	 wrAFLMnqYmqJs+BaTRa0L39/8JVBvyda8J+nL0rRBpmN3hOO1IuFj2d1OC1bMggbsO442
	 XhRJocvAhIm8RFNbup+Jte67UdSJbhDaqN1bE3EFGCO6iNoCjpdSyM3giPzPH6BIKjf2Z
	 xUNPlxDED6ZeM4dF6vGJQzNkyurIA2znp1ZQS/f6jJbdiAyi4lskgkD4YWTGese+ghA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900379;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kiYYiMJiP53IVnMSO+LTvW66Rwpnr09/GE+/26VPLf4=;
	b=MZfo1ckXwmH2xRrqhE0EmPgUDTcVl9ebSiTMDIMgW/xsUP/OvT7q8ZFN9u7vxNvMnC5N
	 mHfUOVrHEJq8YFagnsZzmoOnPkLEXnvg21j+b6Dllhmw6I6egZjtTqFFympt6gzlv3PdL
	 rGblp41QKL//Nlhe8fYnxG5VxXvJaUr+QskhRcQf2Wq5vfwaaKp3nRyr4elPXfwcdBvYq
	 srTm2CMBrKkri/sdvy232SqG0T4Dmaq8aKUt+ZQ49vW0KAQ1nkZvYwfmfXJ9rZ3GtBhx1
	 TTS6aASAJGso4leKNgPZ8b0JDyYcr+Z5Js/Cy7EMk3Cpc7tsY8rpi4sBc3OJcS48Evw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zpe5ytsq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z+hBPfsD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BA7F606A323
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 10:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BA7F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zpe5ytsq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z+hBPfsD
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7J61H3177979
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 10:59:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kiYYiMJiP53IVnMSO+LTvW66Rwpnr09/GE+/26VPLf4=; b=Zpe5ytsqc2gDwARY
	ACzqa5Qihm32Da0ztWHFiScuiFe2RNlNFd+8sMj/0S8eArs2fwHsBirT3CkvMsTR
	hYOyMnChV6bdii/xgKVDHb7QTAO0X4RpQJE3d8lnSXUAAmi7nGEIyvzEiGTmI01S
	0l08hA2s9yp9Bgz1UAq7pn0XRHOShJfUIJBttkT6Si8F7BuHW7yWVhrTtWvTcUOe
	co7xepd3a2q02/HdOAiZUkxCXhc7gHy2b7S0p6a+wERPAnJ2i3n1tgsfTXMXKy7J
	IzqUOnyKBJBATbJJs5o7LTTziZo9X8jvH3nXqTkb2RV183siW/eCeJ0yy0o9ddxI
	hL+UgA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8gsue-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 10:59:38 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94964828890so44742585a.3
        for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 02:59:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900377; x=1797505177; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kiYYiMJiP53IVnMSO+LTvW66Rwpnr09/GE+/26VPLf4=;
        b=Z+hBPfsDSuz+o8a6/qXFkytI2DxKj2mD1mtLvXsFtM+zMJKjvOnZEeGhhVseDg7lfJ
         xt8XeMe334+F0gxEsBJXJWq9oAgYI0dW9K0avbSJsKB/TVQCVJK3iZwN7TGpjv8m/Cdo
         R9FhAmPcjGCDhfwnX05G2FQhdduq5JbWhxU+dkLFUAF9tBmQauBT9/iefTNhZ31hH3ZM
         728Brwy4AQc8dWeB6/pqt7Kz+WhtzXVIqrgkEEIveb6g12xfVJHCwy+jvdh8oRntrf9l
         5AvU/FmYqzNDcC60ff9QgCwjAJpRY0rqPBEpAtgBBIWY5neNkglGOkfzXQhdygpRzOGK
         rBMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900377; x=1797505177;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kiYYiMJiP53IVnMSO+LTvW66Rwpnr09/GE+/26VPLf4=;
        b=LUOOW0Yv2/DMPEwoyeFSaawqGPyujmINZXrz3RQT4BvM0osoer5hmrLbtNAVvK8PKQ
         PLLYe8BjPuXGtkZEawblFg8CO/KSd2hGgsHL1AL7t/BC70Hm2oRojngPcqDrMxiV+8kO
         ShfqY8C+lh9iLWcCGZNEuuP9+l29GaQK2MRWqcvygX2gFVtySltpZkBa7eOWsLv3giK7
         IPcZPSVYQBYlK3oTfGrJY9APEXRdRrhfpMF2zIftRpHmCs0+McyOC6cByu/N1Zj8frfT
         T3Xai9mJnxwkjsdQJCUp6255pTnSMonyqWQy6BQFM9C4nt22gYswSBYZpDf3X86H7eJ1
         GHkQ==
X-Forwarded-Encrypted: i=1; AL+hErGa3iBZeIEZ35uOmWsFjU1bvA2kII+1la+ofRjunN9gNkJyH3pPrX3dJCx/tztjkHZiENUSxmSTVPeS0ECXB0Gu@vger.kernel.org
X-Gm-Message-State: APuU4Z+DW27eqbfZTRX91FXcoKLWZ3p2/DvuMY9s7N+UyE5b2SsPa8uU
	SYWYbvSaMHK8o9wAVeIIO3fGlTW+92rDI/Mmc8Wru6P7ztLi6M7K/K0yevS5KW5wxzHIwH+VOcC
	tEAbGUUr/Yju/JQMv0zVTJABgEN2uQeOApzupTnws8ke2fShrSXrpmTCn8cTGqQhYTTBX6JtV
X-Gm-Gg: AZFdTZcRBFs9G+qMFngIVgm1LAUlOIUmAeS9yV83KsC3ntAzSgL+ORPa380BYA+LuE9
	TstZf17jomkwU+zMgPhcEhTn4KICOtwng6/D3F2l61HpHkQE17dayTpDnzgqD1dRKYwGGvhGa87
	6f/hFifIMBGzkfTzQYrDtxtjxh+zhUegUOCgeedAvKqZFRhVq1yb9W6WnrPwApMrfkJIP6TBYYN
	AwL7rptWV+BshcdMP7GlOSG+dTEiBmzqfnzuUQQOPdErFyC3XJeC/SHFMQt3As8gRGKEQsxKa52
	05S//aJr6TQsjzICTdaziMusv4xh3emQUrv23WQ6fFWZr7AAYCTjD39yLfI2+HuAHuca6kNWUHX
	m0qJn+RE61IanpdKZp873+WRyBeFRyi98RW3rQu7/qhY+2siERCj7gAmDSRRehRX9k2BkaJo=
X-Received: by 2002:a05:620a:a181:20b0:94a:8a50:6871 with SMTP id af79cd13be357-94ac9341286mr623400285a.2.1796900377343;
        Thu, 10 Dec 2026 02:59:37 -0800 (PST)
X-Received: by 2002:a05:620a:a181:20b0:94a:8a50:6871 with SMTP id af79cd13be357-94ac9341286mr623396785a.2.1796900376767;
        Thu, 10 Dec 2026 02:59:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be666410aesm1591948a12.14.2026.12.10.02.59.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 02:59:35 -0800 (PST)
Message-ID: <74cd36af-b763-4cab-99f7-39e59354ea8d@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 11:59:33 +0100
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
Subject: Re: [PATCH v3] FROMLIST: remoteproc: qcom: Fix coredump segment
 addresses for relocatable firmware
To: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
References: <20261210-adsp_ss_dumps_parse-v3-1-bef12d250bf8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-adsp_ss_dumps_parse-v3-1-bef12d250bf8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1a861a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=TzCugZT-I-DhGONBxkQA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: hSsWhx6XeaV3lCfKEI-5Szx4MT5daXAp
X-Proofpoint-ORIG-GUID: hSsWhx6XeaV3lCfKEI-5Szx4MT5daXAp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfXyMwCTd25EoyL
 6TZ3TkvGE5tKjDfshKM69f2N6AqQOYaSnlBadO0JLw4sEZXBXh7B79Qt1e0FOLDSy9iSppe7+T1
 EikShDJdgZEfORRfDfFXEx/E14V2UsAx7aUVPvm4xf4FUTB8oEnnSEhOBOz5P3AMMus6PUx1nnq
 YETX03cZoTtJEXEaYBmounC9BPhh/7WfQ/SuPnqLAq192g5Zs75fLHjw6yzYrsqRwp0btaqpLwn
 +ZwcjA+6CQ+1WcpLM1UnGAJoEDSabNg8FUYEee4xRSVEmImU0qzwDAYIT+UEmwzVtw/4khHQ/JO
 5cbfaFOuA/+0Hxp7sfrQjWgEmuevSZK016rq5dIVbeB5IeoRmNL07mKZ/i5NMSIdAizdnlLiAjZ
 lXMf0Ta/hjqhsglaUCzyKkCA9GdgIwBCJ/C58RyOFilj+0afHgRZZ0W/q2kuMJD0G3H/FWrUKtX
 y1On12c1LooEiWm3/VA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfXy0xpZpjNeJv5
 wKWbNpRsjed+Lnk1AVlilF4m5apQINiCKmQ+hSpJ21/rj1BqwIksqSaY2pJtXg3gb6+FtNnkQzh
 YTtDp/VpJDEIk+eSaA+k+/ZC7PR5wTw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043

On 12/10/26 11:58 AM, Anurag Pateriya wrote:
> For relocatable Qualcomm firmware images, the loader places the image at
> a runtime physical address that may differ from the ELF-linked base.
> Coredump segments are registered using ELF-linked addresses, which the
> coredump framework writes verbatim into the output ELF's p_paddr and
> p_vaddr fields.
> 
> Debuggers rely on these fields to correlate segment data with symbols for
> stack unwinding and variable inspection. With a relocated image the
> coredump carries stale link-time addresses, making post-mortem analysis
> produce wrong symbol lookups or fail entirely.
> 
> Register each coredump segment at its actual runtime physical address.
> Update da_to_va() in all affected drivers to match the new segment base.
> Apply the same correction to the MSS driver, which open-codes the same
> pattern independently.
> 
> Fixes: dcb57ed43d9e ("remoteproc: qcom: Register segments for core dump")
> Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
> Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
> ---
> Changes in v3:
> - Fixed incorrect rebase of the earlier version.

The FROMLIST: prefix needs to go, too

Konrad
