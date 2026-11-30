Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041935;
	b=BTKylT2JU7sLk2IOlSADb4bCuxlMTI2l4es8y3oqLnh8bwuKyYunwcrCPVKpI8zYet9G
	 9SZGgxldf4whuVMcWeIVOfDuqywSmqKRrTQFeYPplOSZj/TQGOCOvIgLPJjIkjtOP5GfT
	 u2pJrT9K5jM4E0RzyapVOFUr+ucMvokhnmplmPYiiMV+BPUz9d6WnY/ut5esXyTU1vp+O
	 fb3yQyz3inIhyQXb4mSqKGrV1XtdQIRiw9wkT/HIdruMRH9vseAHtPPHVaZz9TH9IGuWt
	 GxIswc2y9jz+zmF5Dt2/BVV+lUTfVQGy5B1L+kv9lDoyNMy4v6J/HDwcD/tXy4amhCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041935;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2Gu935PpdmXeJ4eXzZ6YWELJlcamil1dy/pvlLO/soI=;
	b=Kkow2A1zG1e8QKb6xEujsITJR7sLx9ZeTYpF3EnzeO8HOL47kpgEmUIe1ek+PahEhC+h
	 vW9b6wgN4VQqBUTK1FQEeM+N3oUgbjjKbuuE3xBIIeatOqm+66+PAAyopGJGf1aFdrPoD
	 fw51vN0Ys/TZpNvPGamKTxbyXYeDFxSDfD1lBUcDgfULHsHOUsnAo8ZLTq2DZ2/yEltbT
	 2PssnD6mWu+kp1kCtGxYwF8GCsS0yvlFG2soMFitYZhbixeM7unHTGFkK6mqMYJ4ccyI5
	 Bd38eCkj7/mlDHMJ3eUT4MkqAbgy+X8ADcuGESzHtd+VIDrC2Kdg4OsZTgtl+d7JPMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W7jEJynW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GfoLNfvU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12D40606A327
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 12:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12D40606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W7jEJynW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GfoLNfvU
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Usjc576009
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 12:32:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2Gu935PpdmXeJ4eXzZ6YWELJlcamil1dy/pvlLO/soI=; b=W7jEJynW006mh6rB
	CRIVpGMSTqEeozalF0US8X9PDqqNFNNuwKlm1lAJTqDeHhOBzgGW/DDczpGatOnZ
	Yu85xTDm7iXaiOqTDQ71P+bTsfMoiEL43816YjEj5e1G+6QtWktso3Aj5zLZYepL
	3+oxtyGknXBudBLIyBXJH0pgS7idC1CXoTZvRuZZ6hAMdU8tXVwcEqvs0+kQWfKf
	XUyeEIhLcRPzulSrKDCN66xZEnzNsYIPZwp2EAxt63vAH2YIgv/DXtwJ6sqX/ika
	Ia9Lk0uXo+EwoNmQV30eTumT7TzNQfUbhQAetHIDT73ikiMSSW7ASQ1XrbUb7hg6
	GF19Cg==
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrh7xk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 12:32:13 +0000 (GMT)
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-4a78d710886so1598487fac.0
        for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 04:32:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796041932; x=1796646732; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2Gu935PpdmXeJ4eXzZ6YWELJlcamil1dy/pvlLO/soI=;
        b=GfoLNfvUWoclAh6howSX/sV4QkYn2//qpcM01BU0ltwiIDwz0VFkX84CsBYE9yRK27
         A9VQHZBGGnHq4qLmbe6t+4kvXU18mOzakbrWmmF/HsX9ENG6CimYm7gxXkZsqjxk5LVG
         C4oIZQK2oVfjzccxq1o4frolk36wx+dgDfwM/gZ42CCC7OCFItAEg+2RYEAFJ+r8RkVf
         DL2Vq+P8WBGwrs+4IBnVH9cYuxIzxBAdr1TQv9SGwcJ1kor3SWBFXAJk0VJ3qrI+ut//
         uSkIIAoC0EK4g8Gan3dr0hm8aedEGBlZVo9TiGH95IlllpqpbsMRHbik5GqqxIvRvIea
         PN3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041932; x=1796646732;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Gu935PpdmXeJ4eXzZ6YWELJlcamil1dy/pvlLO/soI=;
        b=WnpXyB/wAzliqtE1lXyhl0LtuTwsJ131rnFlaaukC0WbhqxSF8PL0OrvcNXYcvHkb0
         9R6ufaZWlYu9SJTJSRgVi5NA854uGo8LjKwU60hqaLB6zDMNew90iHp9glCvSMuqaHLB
         q9N9VRWL2FmGRQFgYH7NT2kadLX1HweonyDzV3nHuj0T6cyRTPYdgFhiN3Gij1/kxrHS
         ZTog9rTc8oqxDpIt/z/ykPLbs0/SlEAmzpA5dpKnBcXd9jXDi7hSdyguMRM3qyYevDqp
         cRF+ic7za4JIw8lf0U0lldzlIKTa4j4CUDf4HiRmJnZnIeT7ws6EPRPV1f2qyNwRLUb8
         gwCA==
X-Forwarded-Encrypted: i=1; AL+hErFVSOetkLzBlE6o1NvJLuHSAG+SnB7DeKkTUTceSxGf3YCUEaLtDN4+OHLyaD6XYMryXC043Cqfi2HQio4nS0dh@vger.kernel.org
X-Gm-Message-State: APuU4Z8yVxas5PFHr+v0+7+PVKZjcYdqyqQlkU8RuRhXCy6fI5nDDnue
	fiwJCmX81Q7J5bAjHNn8oYWuw+/6rRyXmgO4yhDPwd9A1cMcvDsPZGKJjXaWfU6X2lJimZwBJFL
	Qukhjsx8Wy498L79YeUBtTGtZRkUSn9qAUCTIZe1GKbVlR7v5H+WutWNvBaal1cJzM5QjaAOl
X-Gm-Gg: AZFdTZfgs8ua+Els03MDEtxL8kO8qEZn0ok4Aul/w/bLJbnAqzmWCCc8+owrUzs1oQ0
	o1W2sH4FyNd5JeD9Ot5ha/WWz3Akgnnz5/mWu2aBli2lhJ5D8uABwVHcQReb90V/LD9QmsinESx
	TTWJkrzctI+052vrSnvithBrRj8aEPqonAdux0DBtP2Gg2nVdWHCDHjtK/xe6vPKA7TKVTOm+Ue
	z2Y1TigBs01F8OuUQm9pJKM5c9I16ZnomB+LYq0aZOILYx0PY5QSffmO5DqQsVgCy0wkkkLSqLm
	RWYRGK7fUvIXErVM/enkIzqMbSe/E2JTNUuzaFX+xEiAXT6BS86cNLCSQKzwk1hv8i+Amp8WYH6
	OHvPttWC58iLkC/0sQHL4nB0G9STlWM+w268CXE1CiqLsKnEP0RfAXo4L
X-Received: by 2002:a05:6830:a251:10b0:862:b0e7:e2c7 with SMTP id 46e09a7af769-863154e42bdmr39033546a34.2.1796041932474;
        Mon, 30 Nov 2026 04:32:12 -0800 (PST)
X-Received: by 2002:a05:6830:a251:10b0:862:b0e7:e2c7 with SMTP id 46e09a7af769-863154e42bdmr39033491a34.2.1796041932026;
        Mon, 30 Nov 2026 04:32:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae65965sm1154238566b.23.2026.11.30.04.32.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:32:11 -0800 (PST)
Message-ID: <b132d257-d7de-4606-8b7d-89bfd826534e@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:32:09 +0100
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
Subject: Re: [PATCH] remoteproc: qcom_q6v5_pas: Shut down the DTB PAS context
 on start failure
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        andersson@kernel.org, mathieu.poirier@linaro.org,
        dmitry.baryshkov@oss.qualcomm.com
Cc: neil.armstrong@linaro.org, sibi.sankar@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org
References: <20261130121801.802305-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130121801.802305-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfX1RTf6XppOJKK
 Bx0gEQ+TYcl40J2SA7iAMdXieY6MCQa2UV3APK1JMDnePlNWuRaFMoiaxNSPTm28cfWqAjkhpSC
 frQRFzin2+iwnYzBtEVDP+O8XP/nEWvmDiEKouUEEMJFBAsv3iDB++7Ve++Kg+x9IWFQyvY7jEK
 vOLzy3jrZYbbvXynQ3ScgUe1RbJvAt7RUGkib9uqKKtZUfXy5JVGBdv+j++98E3M9Zr5nMGCnhS
 kXg93F/vpd8lxWnYEDGga4Kf57XCtFzWjsFv5KTex3DTJx1R5w5sIVabe4bKxEfs+C49rdewzBO
 WModsoWzaUVP1TCy/fnsy1wnmITpPhHyp73+zvUOshgR675ckyXyWdqFzdoap+KD73nF0gY1vVB
 3n/Jub5RUBo0NiJNwtMEVyUU6nK2RJruJyBBeCyrxJWqtJOZKgF70vcPQP4Cahbjqt3RAepfdA0
 ZaRfhkfIQlBUK2jNBnQ==
X-Proofpoint-ORIG-GUID: VAYdCDR_JwA3r43xJigyYrF0i1i6wWC6
X-Proofpoint-GUID: VAYdCDR_JwA3r43xJigyYrF0i1i6wWC6
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d6ccd cx=c_pps
 a=zPxD6eHSjdtQ/OcAcrOFGw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=pMvM02ackiwtILP6LhYA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=y8BKWJGFn5sdPF1Y92-H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfXxzJZk0CyYCV8
 A01442ggMGylbvUqI+87Mx1wUP1JAtgH9VBR9LJeI3b7CuZaL9e1wWVPFPgdAWw351JQJ6kigyx
 ReP88CZ85k/8+hqjg3JoLcmey/SMFX8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300049

On 11/30/26 1:18 PM, Gopikrishna Garmidi wrote:
> qcom_pas_start() authenticates the DTB image and releases its reset
> before loading the main firmware. If anything after that fails (loading
> the main image, mapping the carveout or authenticating it), the error
> path releases the metadata and unmaps the carveouts, but never shuts the
> DTB PAS context down again. Only the start timeout path shuts down the
> main pas_id, and qcom_pas_stop() is not called for a rproc that failed
> to start.
> 
> The DTB context then stays authenticated with its memory locked, and a
> retry of the start may fail.
> 
> Shut the DTB context down on the error path once it has been
> authenticated, as qcom_pas_stop() does.
> 
> Fixes: 29814986b82e ("remoteproc: qcom_q6v5_pas: add support for dtb co-firmware loading")
> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
