Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335890;
	b=AJtPOZxozghXCTBFduC0mEinKcuaRXlgGhHXwRkI9wlzydv2gluMZ5dLjAFjA447OkMn
	 YpUaUG6YVqrZMA+0WgVZ0HuhHn7mptyyyqwOn9HjLL/P2d9+LTIRVl8RIYiRvsUaeUVry
	 PbUNHoKg1Op91I3dTvvoGKdRSyDmC/3BvcF7CxH5Yjk0YU9UipD1tkvL2aAi/JDoR8adR
	 9NIa0zc2ImKTiHtRyE893wjPjc4flA+8DQtrRUQt2Njur14M2kE6hBdHSO8wF4ANytNue
	 piv0JEUt8L6HPJcQhTEZ8OXLLYWBrU5tQTgTffN2jluxX/H7uqWSp8cF1nGwXbHG1OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335890;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zxMQPxaLN3xRtrROAQdusBD375YsMEoV/6Osbmcvbg0=;
	b=vfD7xfeguw1N73UTLMGbrHYbQtWqlMK1k4Zl45x2VYwrsMAKFaqPaHLkzDpYsxtSnoGt
	 nTRtymww+t8wrzFzYUa2CRkMvcyaxcztSLKk+v+U9Lv1/1vkCmge+F9BQaxx2cedf47xC
	 UqTN/wYry3H9g+ff3mxSfp+OnjOMoqRc/S70xVh8EhWqWq20j3I9tH9WBY7rHzR1tn2ip
	 V4n6/6TQBwDEcHk34rD/fcYtz5tyfOL2pq/QJWMEo4uRLV+LQCs0l8I+IGoZM+70l5p0t
	 bu2lPnSVM0n2oFwgERHIfRmqVkG2iLd6R1i/fHGnPPgQ98pnpazD2/+UoRFTpGPlHsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZuzikiOW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NFXLqr2y;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95B6F606A33C
	for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 11:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95B6F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZuzikiOW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NFXLqr2y
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9KpLZ726360
	for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 11:58:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zxMQPxaLN3xRtrROAQdusBD3
	75YsMEoV/6Osbmcvbg0=; b=ZuzikiOWEBNNg4gZsWbyDDJ7La9lPljnbye9/S1p
	W1of3V5tgo3ZBn+fE3YRe+FKCc+XcspG6hXlXoqks2hSqrOzalwa8MIVHyYUXsi2
	HJZK/5w77f5HEkZqlYTilC8Ukw4TnrlSKBzADOVmUGyueC/DM7+gnmQTXe0fjYwy
	eBJUpSCAXr16Efww9zE4tl34tEF16o+Uo1eMDyn7SK/IdWzptkCq7wssw6Q373xI
	IiN1UMSJzCErgF1sCqg/ySeewIFbFaboEH9Mu+EAgRogLkOzA3iWOsEieE8UDfI9
	dtYQCTPEXhGl49x1Ydef7kOi1iR8mJnGSTVJLD+OWIhgwA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhtkwf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 11:58:08 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ece60633fso10791171cf.1
        for <linux-remoteproc@vger.kernel.org>; Tue, 15 Dec 2026 03:58:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797335888; x=1797940688; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zxMQPxaLN3xRtrROAQdusBD375YsMEoV/6Osbmcvbg0=;
        b=NFXLqr2yqakBh9DsdHSePi2V7IRHoOdDUg3+mLN/vpCqzaGRXVttaW68uy4154kGFw
         BH8tJqF42SPcSuprMzfmPv3sl7wMZq0KUnCkcTm6us9KEcupuyJhtz3v+uvjR4FAoZca
         Jk/odq1bxjUi5jr7tr2j0uaJ18lUQXzqG0GcqfSORUM5TrbI+gQnpkUZs9nXvamUtEWz
         E8MGiB1zmLeHChmhMl1n00zfYGRJYJzL/bB5FxKUkVBtI3zPFaUcH+ZI49STqjzqvZNe
         ZN8MtWOvXRqDSopGJJua86r/YfYpDFRkExtsLnQiLVlLYY0DWsBtOR+Cj5no7H0zMuKc
         SrYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335888; x=1797940688;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zxMQPxaLN3xRtrROAQdusBD375YsMEoV/6Osbmcvbg0=;
        b=P2Wil7GisHzNI95iUZWGsqi4m7uKYQhtk7Qd4ZPP3ouB66ZsST1VrsKpRGr7v559uu
         bvh7toCmmPlVxDwSfrBdJiOL89ia8MW1SbUYVJWWXFUtLhJPegTQvtAFS1V1tj0CKHhf
         SrMntQ/G9UYSXq5hTbxydHNWe8NWDueXgzRTWfBLayHyI5x9MafZm5WaJSmsBZ1pKDMS
         IZMhRVF1sSAeQpBE5UUrbUcUbpHNWgDrELdG1gg9wCgUfOcB40w0d0W5sArenmytI49V
         JyhyU+zu4kQHqHo9K78Brm4IR0/TdnptgK3ckriian0p5lUZqBrBew9k4aueJg/s1P1O
         tHfw==
X-Forwarded-Encrypted: i=1; AL+hErG/f9L3pvTNuupgNhQxkh7RoUW8tTiPIQuhoGFi6tcr89l7gXs/dED6sdNuKp8xK8HUMKOP8CSV5Ck7IedUOOyO@vger.kernel.org
X-Gm-Message-State: AB4q+uHcTiMClSHux3tlgl1A/pblVxfhYEhFGQc78FEdeIfjpO9oul73
	zcEZ2mkmEUNyAS6ZoSH4fd2HlqeYAQ1gQCpKfxghYW0rAyl2u31A9SBbmnYWgGc7ZCP8pg4mS/x
	66KzS7W6CDmKEJ4arSmeg/RRLsgnDkZXbcF4xZQqg678QnNTAZulNUNWJa1845DtI95H8mLLW
X-Gm-Gg: AZFdTZenJ1MBjkpIUzvO+d5bk+dzarr4DlqAkFpNC/lZ4MgAR725v4TUrMYKNaSkLEl
	hgBSiHRWlukQeaqTWL0gxoRjcZyeYL2JsZ7aqHXQfRP7wioAoojcI/NGgjDgSicsfHqJ7UiMZet
	rnHr9InqabMHYlL57m/uVvm0lOA1u+aIXdP4VEevt6aBT3CUfq4dsRrBX1fLDOLlcufSi+2Lej9
	AMTWyzDVu6bcG0vzGCZvM7/OdZ4T0t+z28XOtyqaI9OFVq1vNRGPaTo1p+TtMpqKv55MIb0fQK6
	8aO3lmYhC3Jd5GRx+OQXZ1kFc3OMRGlFBVUHOqgPhjzhtC9dBAEFEJXW5CKoToTjxZfgb+wMUW2
	bWcuvBb8owLfNkHLRd61yek4efgclYxRnkP8Ft1FEX16VIOKoQNBoLX3P0KkoDdqAe8pAXgTyvg
	==
X-Received: by 2002:a05:622a:c86:b0:530:ea8c:1b6b with SMTP id d75a77b69052e-55eab4d1f0amr159504021cf.3.1797335887735;
        Tue, 15 Dec 2026 03:58:07 -0800 (PST)
X-Received: by 2002:a05:622a:c86:b0:530:ea8c:1b6b with SMTP id d75a77b69052e-55eab4d1f0amr159503061cf.3.1797335887092;
        Tue, 15 Dec 2026 03:58:07 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fe0esm3295644f8f.2.2026.12.15.03.58.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:58:06 -0800 (PST)
Date: Tue, 15 Dec 2026 13:58:03 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: muzafferkadir@mainlining.org
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Krishna Manikandan <quic_mkrishn@quicinc.com>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>,
        David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v9 8/8] arm64: dts: qcom: generalmobile-shamrock: new
 device
Message-ID: <sl5vcu5qbw5h3vouacwvi7fdcx4eeuz32h63zrmahppyetqokz@6z3htns6eu4a>
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
 <20261201-msm8952-initial-support-v9-8-06eea7c97f69@mainlining.org>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-msm8952-initial-support-v9-8-06eea7c97f69@mainlining.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX4L7B630hfqr0
 8uVN/abIEJvrCComQI9GBk3+RbKXUKl9weX+lcsoMspUhspiNowFfhdOU8tZ0FbEvxCXCHeckZR
 3mUGzxruWsTlR57Yb6DKMpbkRijUjo+GqXALEwAVixEnaqGn9Hf1CFn24yra67G1KWvh+Kyy/P0
 QQ7jG/wOkjspGT6zwfAxSKHOkKmNLfW0RC+li+y2U0eQTkIRhjCu8c5HcciXF9YsIWT96uUrdZT
 qdJhHp7Xx6EMAFrx2h1yFt1wbC7oWZNuh4O2t6II5UoWnLgS808TvamRY4DmtclufyXy5uLUWnG
 K2uOv0UZyB44KYLv2UcrkzSgNN3A91HMG5XyZHHZsxVfbT4dsdtjDHGF6EPywbdB0yFPOu26D0X
 F6qikGQmZY3bWchi8sblaloukABHGIcAPtW9wMp4B1rfTxm8Ro2Ddx+jalIglHbg6+jwS5ccraj
 tMk4q8igLmnDPR6QGyw==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b212b50 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=NCdQflJRAAAA:20 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=gPgdecO3v_1KJYKv7AYA:9
 a=CjuIK1q_8ugA:10 a=dawVfQjAaf238kedN5IG:22 a=AKGiAy9iJ-JzxKVHQNES:22
 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: U9ru82H6YsPFzm3Jg5pBM8dhYllLcTJf
X-Proofpoint-GUID: U9ru82H6YsPFzm3Jg5pBM8dhYllLcTJf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfXyL0HPi7qr563
 kw16NTzyG5neYxX0PK02UKtnPrtSXESXBprINS1ltlyfP4V7A+JepFLvlnTWwbTpOKE2ecI2r5W
 iwkEBr2qERwg+fwLgXYLR1Cws7IbeZg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150047

On 26-12-01 22:43:50, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add General Mobile Shamrock (GM 5 Plus). Shamrock is designed
> similar to L9300. Downstream reference is [1].
> 
> [1] https://github.com/Asderdd/android_kernel_generalmobile_shamrock/blob/cm-14.1/arch/arm/boot/dts/qcom/msm8952-l9300.dtsi
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>

I'd change the Subject line to something like:

arm64: dts: qcom: msm8952: Add General Mobile Shamrock
