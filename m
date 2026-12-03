Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305317;
	b=XaBOw6wtwbGRrIH3u2WemRqgB/o4TGr60CC0X7W8gIBEvj1UzIRLhWSqTVijvVL1bXc2
	 z8+QZtvHYGL1F+Zd5LbujGVYMsh1+rJf2WN0iTlLE2b/m32qYbnnIYX7NxWrgkMB1bfvX
	 1qEsingxA3WoZdpk4jvlHENG9FcLraOvsvYr2ajDSXfQcrsw5EILjBTv6Ubn0Mjt5z4Pj
	 u7Q+m1rG4hod2Q8AyHJqBV+6Ypls1ah0HJeQSLocv/xMCkCMEvfwLv1XvLTVx2pISiy3r
	 GzBGQAOMt45AK+E1WmILAjhm+dygSgoKn9axPrVH8loWKxJsXIppAeBQvDz9fBWvBRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305317;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XgBhbFtBMSW6VZ2LjlgTAtr01R9CNuPvEXTT0Hp7T2U=;
	b=mR6c19mYcN2AUJWX9aj0W53TL5Kvd5WG8hmiUhTZ0mZf3KidJKF+GfKZxlemhVocxJrp
	 mkBaRbBHH21ooeSisTy1rP76Apd1a+3ZqqqCVcYoqyoaRyH8Janb1Hi+nsKH8GSLKryds
	 578yVIy7ckzjw02lf/4+u2Yw+BrUNrI0CUESxN6o4HNOhIDz4t3IE7Sj61LP9qD1O0ejV
	 B/a2YUTA97n4Wh7yMFaQnosfZ0IVvZCU/BthTLjopXH/AG4QTcm4xWk+zaxUZxDTgrJF6
	 WQ3gDqPeL/eHWM6mQ2IsEXld0dJpKAk7GUykXgDSO3gTPGV6s+34+8bKZZnkZfcZ5uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W9vXAYJN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QWrRSJVf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D106606A332
	for <linux-remoteproc@vger.kernel.org>; Thu,  3 Dec 2026 13:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D106606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W9vXAYJN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QWrRSJVf
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGQK9757033
	for <linux-remoteproc@vger.kernel.org>; Thu, 3 Dec 2026 13:41:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XgBhbFtBMSW6VZ2LjlgTAtr01R9CNuPvEXTT0Hp7T2U=; b=W9vXAYJNEZFobMNT
	C3n/zM7/1DXHrwie7snhExkULgHLdQY8RWil+a47ffw+/3uEfM8BunWKWrDFIn5k
	kl9VUw0TZ9CjabPJOLBgt6GfFIxJE8YDLOsPkJtu+fulv9o47UUkkyFfFWuiPE4h
	tA1Rtlky6EjdAMBfNtyXp8RWsbvqGMmdpnmPuGm/2zrO8WPH9GQkH40DcZVLyiCi
	EvbErjiU5PV9yItUfidaz3LjOFHK8WjHdjGJgYBZr4jzs2IdAqSkw/G/Vgt0A6Aq
	Zd+tHKDuIJmTIkS8Di35/kEyIhK2BKHNl6F/5eiNQD7naJYgovIHkX2k0no/rRun
	P+WMAQ==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqhwb0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 03 Dec 2026 13:41:55 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5ecba171914so783292e0c.3
        for <linux-remoteproc@vger.kernel.org>; Thu, 03 Dec 2026 05:41:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796305314; x=1796910114; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XgBhbFtBMSW6VZ2LjlgTAtr01R9CNuPvEXTT0Hp7T2U=;
        b=QWrRSJVf9KeWGaRtoZEXlxKZupfu7itdKxgTu0H4lPZJgI9h+0YNIYhEX8Z7P9fkPk
         ReCllPkMIY/xxw2EcISS2V6G4XIct23SE+OrW7Kc3mmgZ8LfxEUgENv+mOxhJ3dRnwnf
         i3UX6okXlNDEU0PIvp+VO3NCxgu8RvbkA82LxsEiWBmO6XDBpNFEj0eWo5ZR1MV5gAvA
         ubLR3k+u8tn+UXkTLKITsRFaq4bQN9FnqTKMyWBYVXNv04NYS3ztzoQ06DWawwNHGkE6
         oukZoU9kPohQFwAtgsEyc9Lrls/NZ/yWlpxQPlfPCHtt9Y+BkBUe/Wtdwcp7jcxG0XD3
         mfvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305314; x=1796910114;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XgBhbFtBMSW6VZ2LjlgTAtr01R9CNuPvEXTT0Hp7T2U=;
        b=XecNKFVgDYdcSiT4KlCfttKDb7ZnoBp9rIvGxLW25aX+754fvWnZnvYyUcgvr/NiXT
         Q0dFW5Glmgwv3ByMlOI/wGmwhstYT4IQZ2RuJj+FNY+VQB9WS4q7AzQej7vzqX111eE3
         xjk0S/C6l+dc2bJi+K8n6G2Mc8Hois+mgu8iyfmSFfr+C58pKbVZ5y4So5g0NIz5pXm8
         eYyQE4YDLkrzxcg9t7jsb7SZrjCjCS4x9pWCxruE+RpFCXq8nX75FvR8mu3tnOxFFRSs
         tMCGL+mCN8EhKXzEkbXyUR6bavDgDF5NLX58U1hKUyivJC255b4do/DKFmiZKd903Fll
         UkYg==
X-Forwarded-Encrypted: i=1; AL+hErElV7TGWDhs85iRIGWUzv8rD+YFWbQy9PnOvQjuo0+5mYD38d0MZXW+IpGU19/zxiDvC2BLUfUZynzyrqvHCZ7A@vger.kernel.org
X-Gm-Message-State: APuU4Z9jH67/5m2Lq3BSoK4M7rs7z+mVqkUqeW+lnHAcgEAOlVl+OJb6
	y7FYjsdiBARQsq5lGpSYQ9Aus+um91hInhUj9xjmC6clGnKwe5jWzbg7teC2tzYr1/v3S/ikIYW
	xEfL6/icJ1mfyDBi9Dp+TIznFe6sdDD67Wd3BCrayJl+uQhKE8nXAInikxMZQvsORLQYl/VL2
X-Gm-Gg: AZFdTZc9tosQfhXOjz+Gsco3dZB1LhG+igyFUGQzIOA49ovcge+o/99YgXHrua9opuL
	8o7xUQxAeseB13+6yc382DWeGGR61z77oaHUFjKF58kJuQ6qvpScf4cPFL/rRm1giktYRQOLm9v
	QO4Oc9IIrmcImRcD4jdZkUjOugUmpPhs4Vx6JW0/5NwVymRGbRJPzMxFA2jg05zH8rhXiX8+da8
	bPWCztPmPdiqqGqBOoMITRTbcC9JXcwmg0p4dcgwwskkLHVbjLXzEhQZd7tUUdpX582lgWEJEQI
	FZNEy/452IDb8fkdszRMsKO7doLwvf3njdtsXk2D3m1O8mZz9Yt3ggVXfzz9oayBnDT/R4eL1Xl
	fGHaHZ5FUGPnDrqPcyJHm29s9ybuPGnarisBK3P9YidkMproalSfbQob9w8MdfNTMB/NyjQ==
X-Received: by 2002:a05:6122:1990:b0:5f0:98f:b8d3 with SMTP id 71dfb90a1353d-5f00f40add9mr1301577e0c.1.1796305314464;
        Thu, 03 Dec 2026 05:41:54 -0800 (PST)
X-Received: by 2002:a05:6122:1990:b0:5f0:98f:b8d3 with SMTP id 71dfb90a1353d-5f00f40add9mr1301534e0c.1.1796305313853;
        Thu, 03 Dec 2026 05:41:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae9f705sm1453673366b.42.2026.12.03.05.41.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:41:53 -0800 (PST)
Message-ID: <5188098b-a4e8-4e41-baf6-20d9543cc0e4@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:41:50 +0100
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
Subject: Re: [PATCH 1/2] remoteproc: qcom: change resource descriptor for
 sdm660 adsp
To: Nickolay Goppen <setotau@mainlining.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261114-qcom-sdm660-rproc-pmdomain-v1-0-980f956e5154@mainlining.org>
 <20261114-qcom-sdm660-rproc-pmdomain-v1-1-980f956e5154@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261114-qcom-sdm660-rproc-pmdomain-v1-1-980f956e5154@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX7/FBTLT98XlD
 RrnbH1g1JXJAr8CIXWUaNaHBW0eMeBnjKmuN1DIKplPVXCRjgevuuvuaEqEigp4EXTAgLuJ2GUm
 8esUh2qJtgLcin8bIF5x0apLeVza/lYSu+ygj7rV/SJAe/BtVOtnI1DEqsTxufqcNDYEH2j8e7Y
 umQWmfC6iN678MUAR3RBH+wHBJngJMvieFYlfbhDNWU3ySC5OzBEFoe+JmeMhfBALzGxh5yCuCV
 dPXch/U7GnPqhv58fGyzgXQzD/myGjol2IZScNft17q8eJM0b8d4V4NVbEx+DDGGIBaUYTcDIOT
 Tn7m5w6Ecv4D/MiEIqiv9K4jZI1tvNEwVOmojYJvGV3IBXCQeJO8LJU5p86AnoAjweXRFdWuL+4
 fTqpFJvulD3E0SXXVbiyHYyJzLRFViW9d8c6XIKzyK5wtPo2DzMVpqrl8ntPADwzwdSBkKDvywR
 xrkeVzsoNrA3ctz4Dlw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfXwpggRGBwadBR
 QaltSFrF6PHXCE22wT5T7dKhfg+QrO/lcvYru/CsVeTHeI2H70e/d6joBYyIOE9Fi+lEjwGPgRj
 bcJ/RCDZnNmVjzO/QXcdfrEmkH8ZxaI=
X-Proofpoint-GUID: Tj1B2td_1v6co8chSxNa81_TTV2KZLdR
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b1171a3 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=MnTBj0CqWD5dV9O5OS0A:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-ORIG-GUID: Tj1B2td_1v6co8chSxNa81_TTV2KZLdR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030054

On 11/14/26 8:23 PM, Nickolay Goppen wrote:
> Generic adsp resource descriptor lacks support fot the cx power domain
> although it is defined in the sdm630 dtsi, so change it to msm8996's
> descriptor to add support for cx power domain for sdm660 adsp on the
> driver side.
> 
> Fixes: a0a77028c85ad1f6f36c3ceea21b30dc43721665 ("remoteproc: q6v5_pas: Add sdm660 ADSP PIL compatible")
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
