Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841534;
	b=wyw8T+kNOgH9uE1n1f+iNFxrZr1eevdviukO7aP5utu3YAvX0q9subgelTzbnSYDJUy2
	 +ALGoz0+ny/raufDsePjM/kEsm97h3LKJlOmfqfMhrduTXthXzmb6flCUc1oxiELQqUVM
	 z1Ocey0quJ0HT1MliMxTPmelNBuzYg4tedVpPvrG1s3vrcelrCJSIZK+xFcJxmms1IIFV
	 +gsj/U09CO2wBic/0mTYH2lMjZfDvFtFW8WNHK9wDmLrBqgXyF9J5hjON87Y+9FWvQEYC
	 aT8SvdT5nm6l9Nh6PP4H0V/0g6i7PdWTrVtnkdjtgyB8L5eokbOR/+XaXpNa1v+kgBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841534;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FW6dK7jISUfkakUW5OwIiGGz8lNMMIpexn+i4cGLJKA=;
	b=0FYc3AbtADJR5Aq57yXRxtPWclSZB0+dMKKdfpH1BNUj9x7pEDl5bx7YZZJYRmp2zJkv
	 39Lf8Fo2iqWXC0aC674GCI7UmU1pbVmC/4HAjmekKwpy1n9LT1sCFrIY0TK+H+rk0JeCp
	 7/RXefX5U1g94TXjPn4vpv/Ff9FJ5mty7JP9/FkRvKWPfPiI6n8ha5uWAKLm8G0qJujT2
	 0lGveiBmPkaIzN1BBLnpc3cDlNgZwiFP1oyrQKm0YniacTZEP+9qx4D1dSueAMiUlG78P
	 ib1t7HtCU4aMIremj/PPNYh0MK1QJQLLPTCKR9UujZEJQk5HmERJnNeHh+eurNYJ85A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="WHt0e9/J";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IhI7fjBx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD93606A325
	for <linux-remoteproc@vger.kernel.org>; Wed,  9 Dec 2026 18:38:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACD93606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WHt0e9/J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IhI7fjBx
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Fj2nq708186
	for <linux-remoteproc@vger.kernel.org>; Wed, 9 Dec 2026 18:38:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=FW6dK7jISUfkakUW5OwIiGGz
	8lNMMIpexn+i4cGLJKA=; b=WHt0e9/JGe4WigZfvWmA9l2rtQwvFEnFh0yXlbzm
	BDd9ISQ4R9lXEdOWQGqrYcO7aFOsiUNj24TylZtNRXRJ1z1YF/6y2qmreZv4lL6i
	BirlMNKR3FDMv9sJW2BH99Etb1BNZFC7eJ0lcVp/teX+MwCr7xb8mWoGdG0UEShL
	o2HJuahCmzZsMYXIbXJQx7d/pIURp2VNrDH+xaVJyuaZiRhIvB0UC2t1RBATmLq7
	XI7VXkSNgVfJIlWunDNrrybDYe0YmbqhmPBbQqucmvF/1bV8lWsaSSzJGjpx6IMH
	qK1A0DbnE4cQoIc4M9VNFEP+LybB2SrqlA17iVOSrW3CFA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf591a3kg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 18:38:52 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-382af5cfc58so3331475eec.0
        for <linux-remoteproc@vger.kernel.org>; Wed, 09 Dec 2026 10:38:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796841532; x=1797446332; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FW6dK7jISUfkakUW5OwIiGGz8lNMMIpexn+i4cGLJKA=;
        b=IhI7fjBxVmW+kJxURUhMjqxihhNLpCqgbXr9dTN3H0ilCJe87y2TsYSZkrfFRcBuU6
         zwwwZVwrzbCDKVCdFfKvihDPrHZM6TgspQkf5MufayZj8xuzw2s2k3EVQzvYNkT9oWfZ
         br78nzmxrnq/ttaOllXWgCIfTXP6i9ghhoDweG4I6qv+GFc641U/3V7dUqO9dPGiTGNU
         cMz4xFW8PRjeyLjprek2A1PZLua1PFybtxdcb3+FJNBWI3ip31sDpDXpri3H0kByDI/s
         UbEZrA7JFIsCqEmpfk8dk885lieEugD1vItMWFax6QzSptadogleffIP/FgL1q2JCXl0
         kwjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841532; x=1797446332;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FW6dK7jISUfkakUW5OwIiGGz8lNMMIpexn+i4cGLJKA=;
        b=I0VWEX+A9OUmO2QJr2mo1AN7Ai8t/ZBT7Ow7eJzOpVSYl4XY6Ywd9qQTxnvWjUVr0o
         oR8+g4UCNh109wVcT9ao1ijzFEa6xhshT5N1sWJTxei19VsEIX9vhDXrc/hfeapgaQ0A
         bIat2DRpZh2exEmj7pvXENN3GlfdAM7CTAc08PBzrL3a8sitIZMMTfKwmRk5PZhFUZ1R
         u5qejSOJKQttfiWFYTYI3iNmxVYKBVIfFO1RrbanlmrXp5znZaTvhRjSDYfT30GP87w3
         EseZafTu4Qi2XPo0utOFS/R1vwPFFh3pfyzbX5LalsmdUtVgkjf3hyGVfnvcMdEoCFKt
         RoOQ==
X-Forwarded-Encrypted: i=1; AL+hErGMtgeCwDwR+0ENc7Qbc8E+Edg6cbkW9uEQUPonNz9BgvZBjEKepJUX1HXn+OeNHNGTmGVdNrwmBpeEEN6bAE2R@vger.kernel.org
X-Gm-Message-State: AB4q+uHNC90d6+XvhbATkarrExyrO+At3BnzPDi89xFRdeJcu6KZoN8V
	JS+Fp35GrqBG7/i3Uw4cbkKzfT39Z7cvzooYRaXMQAxlelJskFep/eQlw64l4hd0bJZOBlRxHSh
	ZD3KxNzmUYelqCVIyGfRS6FBxB+QwkbloznSaM3zj3pWOUegvl9n/K9IQeTMEdMvc9EWEkbkK
X-Gm-Gg: AZFdTZfN5/JsdGPFwEYMODLXLdFa3ocAmVDcrNwpIOwplqc7zCQAH+N/afTAi/5oz28
	fpkCyn5UKKo61QQ3WYf0KnEG4qbmHfc0wcKYpcEdWGynlFCKVF2WF5a1fZXklcbja0aLVaVN+z4
	fZV1cO7CJYyJf64ptRJoZBJYf1AlkYaQPJS+tG2KCImBzfEtMq8o20sgZozleq1KeQeN7ism4LW
	NdC3SHwppgo4k9phWDx4dA5qOIm5V1q/M0K/xbYCz1XISKqPaCEjtu7WQjjcvTMEpsRhPmF/cPP
	/tJD4aRc+SIRjTjX3wjml6O8eI1V66xFK3QzmOjKSU7zZpaSnZA7NhfsBYlb1VNZ/Z3GIxu/OiS
	9gPoqQYPlBrgize3CCNptBr9GFq9G7rdTC0M+4NKiJq9+Vgs/icS+KcJtWqv7noYYv94g6DG89m
	vQ
X-Received: by 2002:a05:693c:41cc:10b0:380:9c6f:ad0a with SMTP id 5a478bee46e88-389bc4fc8cemr3222520eec.10.1796841532062;
        Wed, 09 Dec 2026 10:38:52 -0800 (PST)
X-Received: by 2002:a05:693c:41cc:10b0:380:9c6f:ad0a with SMTP id 5a478bee46e88-389bc4fc8cemr3222483eec.10.1796841531296;
        Wed, 09 Dec 2026 10:38:51 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6ada5sm10787695eec.10.2026.12.09.10.38.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:38:50 -0800 (PST)
Date: Thu, 10 Dec 2026 00:08:44 +0530
From: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
To: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 3/4] remoteproc: qcom: pas: Add coredump support for
 secondary processors
Message-ID: <20261209183844.wvms2kngmtcaca64@hu-mojha-hyd.qualcomm.com>
References: <20261126-oob-support-glymur-v4-0-ad4ec5dd4b0a@oss.qualcomm.com>
 <20261126-oob-support-glymur-v4-3-ad4ec5dd4b0a@oss.qualcomm.com>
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
In-Reply-To: <20261126-oob-support-glymur-v4-3-ad4ec5dd4b0a@oss.qualcomm.com>
X-Proofpoint-GUID: fFYumsHxsftzQRZGft-tlSIk6GNherZp
X-Proofpoint-ORIG-GUID: fFYumsHxsftzQRZGft-tlSIk6GNherZp
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b19a03c cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=5Ls8hqKRO3h5Cs9CrFYA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfX+Dr7SVnatByc
 K+1eZaInP2d43deTnjwOdrVqy5RQQ8prMrtBjA7bjDN26bUUJHim4sAwIQLwOvXqmaTJ4tEy9Ek
 JeCPgyjLpJMmZ9UuCXOS7jI0dg+q3uA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MCBTYWx0ZWRfXy4g76PwE5Gmw
 T+XCObwkptFMCSoJVTWcQr7M6FonLachwm4KyEZJiuJ6W5ujbTQPDnZsvmgpARq1G9UWSPlArv5
 52mHbtw/ene0g51eRf9xhjQMCjEULGDNsf11Gek2zt3kBnIfTj7vWUFVG4t/SMdh7088BaYIjA4
 6SAHLGH9KBtOPYEWeOf0p1NsyAnxIwPuYcqSZA6o9EooH4a+qAjLHTyoVelOv4KNprghBfyZs9a
 KZOhFq7tZiAN5p8hRtnEdot1otd9nqAUcQXSQgSnzLvteraSSg6UEcfln7oLjB8ivaD1rEEF8H/
 Vh4PHkd7G6WnvZMR31ZDAshXaySE8/z5JmAIc1KYTfAz33FNiQmFQ3r/h7IMdUDi643djLJIfEn
 JW2yXmt5icAXWv7nefu6jlRI5NMT/Gf2jBkjoQxQktsLgvDVP9uLTVowkaP/PkLRZ8OGeLfzZD1
 ZflkaM1Q6iIAs85K1gA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090070

On Thu, Nov 26, 2026 at 12:43:56PM +0530, Anvesh Jain P wrote:
> Add coredump support for PAS remoteproc instances with a secondary
> processor by registering dump segments for both PAS firmware images and
> temporarily mapping their carveouts during collection. This is for debug
> dump collection and does not provide operational device recovery.
> 
> Signed-off-by: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
> ---
>  drivers/remoteproc/qcom_q6v5_pas.c | 81 +++++++++++++++++++++++++++++++++++---
>  1 file changed, 75 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
> index 1e51371e445f..1e55b00357c8 100644
> --- a/drivers/remoteproc/qcom_q6v5_pas.c
> +++ b/drivers/remoteproc/qcom_q6v5_pas.c
> @@ -138,6 +138,7 @@ struct qcom_pas {
>  	phys_addr_t region_assign_phys[MAX_ASSIGN_COUNT];
>  
>  	void __iomem *mem_region;
> +	void __iomem *secondary_mem_region;
>  
>  	size_t mem_size;
>  	size_t dtb_mem_size;
> @@ -185,6 +186,11 @@ static void qcom_pas_segment_dump(struct rproc *rproc,
>  	memcpy_fromio(dest, pas->mem_region + total_offset, size);
>  }
>  
> +static bool qcom_pas_has_secondary(const struct qcom_pas *pas)
> +{
> +	return pas->secondary_pas_id && pas->secondary_dtb_pas_id;
> +}
> +
>  static void qcom_pas_minidump(struct rproc *rproc)
>  {
>  	struct qcom_pas *pas = rproc->priv;
> @@ -611,21 +617,44 @@ static int qcom_pas_stop(struct rproc *rproc)
>  static void *qcom_pas_da_to_va(struct rproc *rproc, u64 da, size_t len, bool *is_iomem)
>  {
>  	struct qcom_pas *pas = rproc->priv;
> -	int offset;
> +	phys_addr_t base;
> +	void __iomem *region;
> +
> +	if (da >= pas->mem_reloc && len <= pas->mem_size &&
> +	    da - pas->mem_reloc <= pas->mem_size - len) {
> +		base = pas->mem_reloc;
> +		region = pas->mem_region;
> +	} else if (da >= pas->mem_phys && len <= pas->mem_size &&
> +		   da - pas->mem_phys <= pas->mem_size - len) {
> +		base = pas->mem_phys;
> +		region = pas->mem_region;
> +	} else if (da >= pas->secondary_mem_reloc &&
> +		   len <= pas->secondary_mem_size &&
> +		   da - pas->secondary_mem_reloc <= pas->secondary_mem_size - len) {
> +		base = pas->secondary_mem_reloc;
> +		region = pas->secondary_mem_region;
> +	} else if (da >= pas->secondary_mem_phys &&
> +		   len <= pas->secondary_mem_size &&
> +		   da - pas->secondary_mem_phys <= pas->secondary_mem_size - len) {
> +		base = pas->secondary_mem_phys;
> +		region = pas->secondary_mem_region;
> +	} else {
> +		return NULL;
> +	}
>  
> -	offset = da - pas->mem_reloc;
> -	if (offset < 0 || offset + len > pas->mem_size)


I would have preferred the older way of checking via offset.

You may need a secondary_pas_id check before doing the range check
for secondary memory range check.



> +	if (!region)
>  		return NULL;
>  
>  	if (is_iomem)
>  		*is_iomem = true;
>  
> -	return (__force void *)pas->mem_region + offset;
> +	return (__force void *)region + (da - base);
>  }
>  
>  static int qcom_pas_parse_firmware(struct rproc *rproc, const struct firmware *fw)
>  {
>  	struct qcom_pas *pas = rproc->priv;
> +	const struct firmware *secondary_fw;
>  	struct resource_table *table = NULL;
>  	size_t output_rt_size;
>  	void *output_rt;
> @@ -635,7 +664,25 @@ static int qcom_pas_parse_firmware(struct rproc *rproc, const struct firmware *f
>  	ret = qcom_register_dump_segments(rproc, fw);
>  	if (ret) {
>  		dev_err(pas->dev, "Error in registering dump segments\n");
> -		return ret;
> +		goto cleanup_dump_segments;
> +	}
> +
> +	if (pas->secondary_pas_id) {
> +		ret = request_firmware(&secondary_fw,
> +				       pas->secondary_firmware_name, pas->dev);
> +		if (ret) {
> +			dev_err(pas->dev, "failed to request secondary firmware: %d\n",
> +				ret);
> +			goto cleanup_dump_segments;
> +		}
> +
> +		ret = qcom_register_dump_segments(rproc, secondary_fw);
> +		release_firmware(secondary_fw);
> +		if (ret) {
> +			dev_err(pas->dev,
> +				"failed to register secondary dump segments: %d\n", ret);
> +			goto cleanup_dump_segments;
> +		}
>  	}
>  
>  	if (!rproc->has_iommu)
> @@ -667,7 +714,7 @@ static int qcom_pas_parse_firmware(struct rproc *rproc, const struct firmware *f
>  	ret = IS_ERR(output_rt) ? PTR_ERR(output_rt) : 0;
>  	if (ret) {
>  		dev_err(pas->dev, "Error in getting resource table: %d\n", ret);
> -		return ret;
> +		goto cleanup_dump_segments;
>  	}
>  
>  	kfree(rproc->cached_table);
> @@ -676,6 +723,11 @@ static int qcom_pas_parse_firmware(struct rproc *rproc, const struct firmware *f
>  	rproc->table_sz = output_rt_size;
>  
>  	return ret;
> +
> +cleanup_dump_segments:
> +	/* rproc_fw_boot() skips resource cleanup when firmware parsing fails. */
> +	rproc_coredump_cleanup(rproc);
> +	return ret;
>  }
>  
>  static unsigned long qcom_pas_panic(struct rproc *rproc)
> @@ -748,11 +800,27 @@ static void qcom_pas_coredump(struct rproc *rproc)
>  {
>  	struct qcom_pas *pas = rproc->priv;
>  
> +	if (list_empty(&rproc->dump_segments))
> +		return;
> +
>  	pas->mem_region = qcom_pas_ctx_map(pas->pas_ctx);
>  	if (!pas->mem_region)
>  		return;
>  
> +	if (qcom_pas_has_secondary(pas) && !pas->secondary_mem_region) {
> +		pas->secondary_mem_region =
> +			qcom_pas_ctx_map(pas->secondary_pas_ctx);

nit: wrap this in previous line..

> +		if (!pas->secondary_mem_region)
> +			dev_err(pas->dev, "unable to map secondary memory for coredump\n");

this is redundant.


> +	}
> +
>  	rproc_coredump(rproc);
> +
> +	if (pas->secondary_mem_region) {
> +		iounmap(pas->secondary_mem_region);
> +		pas->secondary_mem_region = NULL;
> +	}
> +
>  	iounmap(pas->mem_region);
>  	pas->mem_region = NULL;
>  }
> @@ -1276,6 +1344,7 @@ static void qcom_pas_remove(struct platform_device *pdev)
>  		of_platform_device_destroy(&pas->bam_dmux->dev, NULL);
>  
>  	rproc_del(pas->rproc);
> +	rproc_coredump_cleanup(pas->rproc);
>  
>  	if (pas->tmd_inst)
>  		qmi_tmd_exit(pas->tmd_inst);
> 
> -- 
> 2.34.1
> 

-- 
-Mukesh Ojha
