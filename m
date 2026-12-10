Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880221;
	b=dxFJfZXoDMtI6JCVTIGXvzouByU8iaiAtU8hDoU8Gg/wa79gDvXu7JfgXPncChnboDrR
	 pRDv6ARGwCglHx43jjZuh3guF+DtEyJoseXChcAl+y7KWLY+BKdwvXG/86cgGtIXpSJ+8
	 Wv1Yg6uQVMIdZQdXHzTDyn9Pbp5o1CGYRKVOlxvyH0uYGI/ew4cAEGWM2cHHUhW65wXaR
	 3KiCoGEuWz2ZqRn/1FqlyERx9PaGaqIBaLQOqlHpSzMzujCj7UOqS67GNW09WOgc65krg
	 2JDnd9oL/2PsmZ1ToreOuzf/C3jr8pUbzYc1ft+dC21YGxRZzh/RLJgyDlbbptAQijA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880221;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5usqzePyLo7UIwHXH5iy8twwBKom53QMJ38ENaX26nw=;
	b=B+R7ZCvCDLrnwVlVgs8+QRuhRdHp62/OWr0ADRx+KpSLx86nw2K4ee6JU/kFlvF5Jc6i
	 2UJYBYh5wDddv8ZOHpOVhJYF/SrmmAt1YDnEPDQegg/YC9tXSbhTuZRoYI//9NsTVN8C9
	 7WAfeX42Kgx5yGOQMQ1FwWvqazo4Vq3sdDobj4oXNfx2US9Hr76kC5PbkhU8xFWCkCgHQ
	 T6z+KiNFYfP6jf6rX9ZPO73qdKnqsLulPLhVafQsj7CVszL41xYIrNei4JEb/yyWNaJqB
	 YkiCdvf/94FYlLHvODljwrIqN7QXLX4j7pXgney+vxfQty75CY2qKklJOPHOuGvq/KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CBXsR2OT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QtL8jN01;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CADA2606A32D
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 05:23:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CADA2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CBXsR2OT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QtL8jN01
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA2lnpi008513
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 05:23:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5usqzePyLo7UIwHXH5iy8twwBKom53QMJ38ENaX26nw=; b=CBXsR2OTUfe60eNF
	muIG6woK9OGOmet2aunkEPwaaF7/xojEHQGmh7gKU4D5mt+vg/MPjCF2a+nO9Qs+
	lz8uckiKdQOUtyHTmc1Kc3PkXShIvij58K9ZK/jFxk5r1N59lDcE2vzbsux4i8ly
	4fbooKU2HI0e6ZbK5fB/CZJ0LFdfyh7Bav8DUXjcG/C/tnnLsf/dtABcsFATSY1O
	84g2ELcPvsLHm93bDNnAnWYPaWtqgznRysqItKnI3c0L0MSx/e5nkj2CYmWd8Jkj
	LXkslpBFyiEMk7aXWH/JfTv8IG7hmp1ryKSPhdD8JfUjkGnNNHBi7YWuz0dafgE3
	18Jx+w==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfcg01ydf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Thu, 10 Dec 2026 05:23:39 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so386977a91.0
        for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 21:23:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796880218; x=1797485018; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5usqzePyLo7UIwHXH5iy8twwBKom53QMJ38ENaX26nw=;
        b=QtL8jN01XRiX0KmydqAh1IuCt3XLNVeNgc2miOdf/Mf9tijRzw+J0QncKDZyejciWB
         zpRUdDPXqP9LJjAF2afu8mxS37+xJe7PgOGA3E3dcUo86P4rzszcaG7OSzb0S7ZVGGCV
         1eXS97jaGnqVJU6k/Lv98kn/LLf0UXFF1fC/C8cwjwLZJMYVsjybJ29fuBBep5bqZ/LY
         hUno+WT1vNFEHMDwxMPA6oDPUPDl8IENHqIZV9gXmfiW91H4z3b0Cuh6k6fAicvSdU08
         h1yUPBBo24NX6kK7O843cgOGzc7+9Ex2C3LGcFvF5b150akgCp3tBMvRD/XTxXMa12j4
         a8sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880218; x=1797485018;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5usqzePyLo7UIwHXH5iy8twwBKom53QMJ38ENaX26nw=;
        b=XCAeQ0q2LWIq4RPsxn80dm1I4Cje5oG5ZLwnRosIRk8LgljdQuoQn2mDlsHeeCHmgj
         tjux1gmEUUHR9/k4wZR4OncSt03/6tgxk5P3PZhDVSS24nSZXLSnUV+SsjAPkpshMheI
         YvStuQgLMJ/jQWq+ELaKFti/KEL/hn0C/3hszqH+NDJvDs/fjcCPhNfPzvHtQWeOaVXB
         RGyWMDPlFzZcT9gOhvTDzndy71O3EUgu8VGPJv796mNJWUHB3GFhy97AhUrp5ispzzfR
         7fTp2atB63TOVD+didxlcvSWc/CubEcsk1dsWAIqa84GTtgmzou7whf3vCng2jvysf4m
         Yf4g==
X-Forwarded-Encrypted: i=1; AL+hErEom2V4AhzzbywFv6+c4f6Z+pqJsZqQrlBz+NQOtgrNmBnVgtTJlNze29mden6vyz+WNj6/+24cB1/eBen3I3Od@vger.kernel.org
X-Gm-Message-State: AB4q+uEM42+cF/tLsFzVV5fs/tNfd5YYdoyzz1CMYS0t6qXz2NdmhFiX
	xUgbp6i4P3NKqJO/WGthirU6h+L5jv46olwelteSvrGwYxgvMo7mnOefk7jIvndOiutYqKnl4/F
	0F8+4qksfmIqvWDHpFHznY6JmHX29rW6rzpTB8dzgN0CekLdm1bWMg4wifTAJavzW3CyA6BA9X0
	isx4kiKRE=
X-Gm-Gg: AZFdTZfG1zfta9IHjNAw/KTZB/ax8gGRYumznHc5ckanm93tJ7WyqTp1AoNbfDZEfqP
	LglP8Xr7MCAFShVpSrIuWrVl7/hK9ZUURJn0jtQCNrWMJam5B2oQm6rM8KjCn/wC1vkYCq/e87u
	21UdKMBGgN9EK8j5yQaeKNHZnycuplludDpUkTAbvX1wN1+wWnnvm/MZ9YUnKX9KDk8XkO3vIwd
	ziNIxGhVeVagqzedk6fNcGId8ZP2fe9FyWaByEg/g2WHn5eAMj0ZIV+aGM/yCgRZfAN4ZHm4TSj
	DAUZC9h7u7Fsqs2yG4dnpxRI/LrKoBHpV8HYCrlcJU79pS2Y6a1WWvf/LL/xdSX6forKsyXw3Rb
	HORAQB9xn2/T8N1wORwPpsJiDe4A8g7jQm5bhqnEtLBRj13BxyATViTIm94RZNnDORC5mQlHG7v
	pD07xpm06P24Zc2A==
X-Received: by 2002:a17:90a:38e2:b0:3b8:90a5:9005 with SMTP id 98e67ed59e1d1-3b890a5bdfemr1909391a91.15.1796880218296;
        Wed, 09 Dec 2026 21:23:38 -0800 (PST)
X-Received: by 2002:a17:90a:38e2:b0:3b8:90a5:9005 with SMTP id 98e67ed59e1d1-3b890a5bdfemr1909378a91.15.1796880217787;
        Wed, 09 Dec 2026 21:23:37 -0800 (PST)
Received: from [192.168.1.15] ([203.212.209.163])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f803978sm1054562a91.2.2026.12.09.21.23.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 21:23:37 -0800 (PST)
Message-ID: <f4da159c-ea4d-40f3-a35e-fa6afb1725fa@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:53:33 +0530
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
Subject: Re: [PATCH] remoteproc: qcom: pas: Release DTB firmware after load
To: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261022-b4-qcom_pas_dtb_fw_release-v1-1-d92d84a05544@oss.qualcomm.com>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <20261022-b4-qcom_pas_dtb_fw_release-v1-1-d92d84a05544@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: gT8v1VpOL3F4iBhg4oaQGWXV23HffxeC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfXyxObrIprnQUC
 tDCklV4s4yBGZ4etmkcclDL4cA3AFiEeVCRPJRCrP8QTgz1VFeH72ZBAbh+C5DIvDyee+3tHUy9
 pp7IqQbfYwU5o2tHfeSnDg2VBsT9Su3ltfmaHcG6LTNi5vbg4JRCL1bilpzVm6E14radnDpJcTl
 cSRrxwx67irCECvFDMUxaV4YnMjmfjzYkkyJFAxjElFkNbQT+SZC25SDTpzzAeYNNlyPxK98l8z
 bKkI4C2TLhfdBWfHtywJkX+SH3Pzv/oTY0UkUR+Rv/OY0sYOCpNkMju2Li6zAZYQsMHtf0F6cvw
 m2iBX47sdHfkiyn1+Dii6fZBm2yh32B3vPi2wsngiROM7uK+Yrx9Wy0aObblmtmxuaIf9Px1isw
 jfalrWRHGpH4sABn1jUVYkZB8zdQ8D/kG8Oo8f0nwuJOzQn/s5+aivxtb0vS4kNfFTnT+ZDJKRP
 DbOmiBd739XE4Wt1rSw==
X-Proofpoint-ORIG-GUID: gT8v1VpOL3F4iBhg4oaQGWXV23HffxeC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX43UdAG76oMQR
 9kwBC9vnLV3QS66EXNiA1nHDynSSHWmfzxhLzhKDW9VJ8mCfJ8YTB1iNlhrizRpDvZQXZSCn93B
 fImCRl2GPcJmwHqxxRgzHR1Ztflyaac=
X-Authority-Analysis: v=2.4 cv=FoiQbGrq c=1 sm=1 tr=0 ts=6b1a375b cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=VoKiTeCIJavVAOBWSpAthg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=OpgpJtwNEdfdaaOfhYsA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100021

On 10/22/2026 8:24 PM, Anup Vishwakarma wrote:
> qcom_pas_load() releases the DTB firmware only when
> qcom_mdt_pas_load() fails. On success the firmware is never released,
> so the DTB image stays allocated, and each later load leaks another
> struct firmware and an extra reference to the shared firmware buffer.
> 
> The firmware is not needed once qcom_mdt_pas_load() returns, since the
> metadata and segments have already been copied. Release it right after
> the call, on both paths, and clear the pointer.
> 
> Fixes: 29814986b82e ("remoteproc: qcom_q6v5_pas: add support for dtb co-firmware loading")
> Cc: stable@vger.kernel.org
> Signed-off-by: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>
> ---

Reviewed-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>

Thanks,
Gopikrishna

